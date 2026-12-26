-- Vanilla Enhancement: portrait finish. Same inputs as the original portrait.lua.
Samplers = 
{
	BaseTexture = {
		Index = 0;
		MagFilter = "Linear";
		MinFilter = "Linear";
		MipFilter = "None";
		AddressU = "Clamp";
		AddressV = "Clamp";
	},
}

AddSamplers()

Includes = {
}

BlendState =
{
	BlendEnable = true;
	AlphaTest = false;
	SourceBlend = "SRC_ALPHA";
	DestBlend = "INV_SRC_ALPHA";
}
Defines = { } -- Comma separated defines ie. "USE_SIMPLE_LIGHTS", "GUI"

DeclareShared( [[


CONSTANT_BUFFER( 0, 0 )
{	
	float4x4 WorldViewProjectionMatrix;	 
	float4	HairColor1;					
	float4	HairColor2;					
	float4	HairColor3;					
	float4	EyeColor;					
	float2  Over_Alpha;					
};

CONSTANT_BUFFER( 1, 32 )
{
	float4	 FlagCoords;				
};
]] )

DeclareVertex( [[
struct VS_INPUT
{
    float4 vPosition  : POSITION;
    float2 vTexCoord  : TEXCOORD0;
};
]] )

DeclareVertex( [[
struct VS_OUTPUT
{
    float4  vPosition : POSITION;
    float2  vTexCoord0 : TEXCOORD0;
    float2  vFrameUV : TEXCOORD1;
    float2  vFrameSize : TEXCOORD2;
};
]] )

Standard = {
	VertexShader = "VertexShader";
	PixelShader = "PixelShader";
	ShaderModel = 3;
}
Eyes = {
	VertexShader = "VertexShader";
	PixelShader = "EyePixelShader";
	ShaderModel = 3;
}
Hair = {
	VertexShader = "VertexShader";
	PixelShader = "HairPixelShader";
	ShaderModel = 3;
}


DeclareShader( "VertexShader", [[
VS_OUTPUT main(const VS_INPUT v )
{
	VS_OUTPUT Out;

	Out.vPosition  = mul(v.vPosition, WorldViewProjectionMatrix );

	Out.vTexCoord0.x = v.vTexCoord.x / FlagCoords.x + FlagCoords.z;
	Out.vTexCoord0.y = v.vTexCoord.y / FlagCoords.y + FlagCoords.w;
	Out.vFrameUV = v.vTexCoord;
	Out.vFrameSize = float2( 1.0 / FlagCoords.x, 1.0 / FlagCoords.y );
	
	return Out;
}

]] )

DeclareShader( "PixelShader", [[
// Sample a neighbour without leaving the current frame of the strip
float4 SampleAt( VS_OUTPUT v, float2 vOffset )
{
	float2 vUV = clamp( v.vFrameUV + vOffset / 152.0, 0.0033, 0.9967 );
	return tex2D( BaseTexture, v.vTexCoord0.xy + ( vUV - v.vFrameUV ) * v.vFrameSize );
}

// Average of four neighbours, weighted by alpha so empty pixels do not darken edges
float3 Around( VS_OUTPUT v, float3 vCenter, float vDist )
{
	float4 s1 = SampleAt( v, float2( vDist, 0.0 ) );
	float4 s2 = SampleAt( v, float2( -vDist, 0.0 ) );
	float4 s3 = SampleAt( v, float2( 0.0, vDist ) );
	float4 s4 = SampleAt( v, float2( 0.0, -vDist ) );
	float3 vSum = s1.rgb * s1.a + s2.rgb * s2.a + s3.rgb * s3.a + s4.rgb * s4.a + vCenter * 0.001;
	return vSum / ( s1.a + s2.a + s3.a + s4.a + 0.001 );
}

float Lum( float3 c )
{
	return dot( c, float3( 0.299, 0.587, 0.114 ) );
}

float4 main( VS_OUTPUT v ) : COLOR
{
	float4 OutColor = tex2D( BaseTexture, v.vTexCoord0.xy );
	float3 c = OutColor.rgb;
	float3 b1 = Around( v, c, 1.0 );
	float3 b2 = Around( v, c, 3.0 );

	// Skin mask: warm, not too saturated, not too dark
	float fSkin = smoothstep( 0.02, 0.09, c.r - c.g ) * smoothstep( -0.02, 0.04, c.g - c.b );
	fSkin *= smoothstep( 0.16, 0.30, Lum( c ) ) * ( 1.0 - smoothstep( 0.60, 0.75, ( c.r - c.b ) / ( c.r + 0.001 ) ) );

	// Smoother skin grain, crisper cloth, more volume on both
	float fEdge = abs( Lum( c ) - Lum( b1 ) );
	float3 x = c + ( b1 - c ) * 0.35 * fSkin * ( 1.0 - smoothstep( 0.02, 0.07, fEdge ) );
	x += clamp( ( x - b1 ) * 0.26 * ( 1.0 - fSkin ), -0.10, 0.10 );
	x += clamp( ( c - b2 ) * lerp( 0.30, 0.16, fSkin ), -0.11, 0.11 );
	x = saturate( x );

	// Cloth, fur and metal
	float3 m = x + 0.32 * ( x * x * ( 3.0 - 2.0 * x ) - x );
	float fLum = Lum( m );
	m = ( fLum + ( m - fLum ) * 1.04 ) * 1.05;

	// Dye of this people's cloth: tints the coloured fabric, spares gold, leather, skin and the face
	float2 vFace = ( v.vFrameUV - float2( 0.52, 0.50 ) ) / float2( 0.24, 0.30 );
	float fMax = max( m.r, max( m.g, m.b ) );
	float fChroma = fMax - min( m.r, min( m.g, m.b ) );
	float fWarm = step( m.g, m.r ) * step( m.b, m.r );
	float fKeep = fWarm * max( step( m.b, m.g ) * smoothstep( 0.10, 0.28, ( m.g - m.b ) / ( fChroma + 0.001 ) ), 1.0 - smoothstep( 0.50, 0.70, fChroma / ( fMax + 0.001 ) ) );
	float fDye = 0.82 * ( 1.0 - fKeep ) * smoothstep( 0.04, 0.12, fChroma ) * smoothstep( 0.8, 1.2, dot( vFace, vFace ) );
	m = lerp( m, Lum( m ) * float3( 1.6229, 0.5842, 0.4544 ), fDye );

	// Skin
	float3 s = pow( x + 0.0001, 0.90 + 0.14 * smoothstep( 0.40, 0.72, Lum( x ) ) );
	s = s + 0.24 * ( s * s * ( 3.0 - 2.0 * s ) - s );
	fLum = Lum( s );
	s *= 1.0 + ( 1.0 - smoothstep( 0.12, 0.55, fLum ) ) * float3( 0.035, -0.022, -0.022 );
	s += smoothstep( 0.55, 0.95, fLum ) * float3( 0.018, 0.006, -0.006 );
	s *= 1.0 + 0.08 * ( v.vFrameUV.x - 0.5 ) - 0.04 * ( v.vFrameUV.y - 0.5 );

	// The background strip is the only one with more than 50 frames: leave it as painted
	float fPainted = step( v.vFrameSize.x, 0.0195 );
	OutColor.rgb = lerp( saturate( lerp( m, s, fSkin ) ), OutColor.rgb, fPainted );
	OutColor.a *= Over_Alpha.y;
	OutColor += Over_Alpha.x * float4( 0.1, 0.1, 0.1, 0.0 );
	return OutColor;
}

]] )

DeclareShader( "EyePixelShader", [[
float4 main( VS_OUTPUT v ) : COLOR
{
	float4 OutColor = tex2D( BaseTexture, v.vTexCoord0.xy );
	float fLight = pow( saturate( OutColor.r ) + 0.0001, 1.1 ) * 1.25;
	OutColor = float4( saturate( EyeColor.rgb * fLight + smoothstep( 0.80, 0.98, OutColor.r ) * 0.16 ), OutColor.a * Over_Alpha.y );
	OutColor += Over_Alpha.x * float4( 0.1, 0.1, 0.1, 0.0 );
	return OutColor;
}
]] )

DeclareShader( "HairPixelShader", [[
// Sample a neighbour without leaving the current frame of the strip
float4 SampleAt( VS_OUTPUT v, float2 vOffset )
{
	float2 vUV = clamp( v.vFrameUV + vOffset / 152.0, 0.0033, 0.9967 );
	return tex2D( BaseTexture, v.vTexCoord0.xy + ( vUV - v.vFrameUV ) * v.vFrameSize );
}

// Average of four neighbours, weighted by alpha so empty pixels do not darken edges
float3 Around( VS_OUTPUT v, float3 vCenter, float vDist )
{
	float4 s1 = SampleAt( v, float2( vDist, 0.0 ) );
	float4 s2 = SampleAt( v, float2( -vDist, 0.0 ) );
	float4 s3 = SampleAt( v, float2( 0.0, vDist ) );
	float4 s4 = SampleAt( v, float2( 0.0, -vDist ) );
	float3 vSum = s1.rgb * s1.a + s2.rgb * s2.a + s3.rgb * s3.a + s4.rgb * s4.a + vCenter * 0.001;
	return vSum / ( s1.a + s2.a + s3.a + s4.a + 0.001 );
}

float Lum( float3 c )
{
	return dot( c, float3( 0.299, 0.587, 0.114 ) );
}

float4 main( VS_OUTPUT v ) : COLOR
{
	float4 OutColor = tex2D( BaseTexture, v.vTexCoord0.xy );
	float g = OutColor.g;
	float b1 = Around( v, OutColor.rgb, 1.0 ).g;
	float b2 = Around( v, OutColor.rgb, 3.0 ).g;
	g = saturate( g + clamp( ( g - b1 ) * 0.20, -0.08, 0.08 ) + clamp( ( g - b2 ) * 0.38, -0.13, 0.13 ) );
	g = saturate( g + 0.22 * ( g * g * ( 3.0 - 2.0 * g ) - g ) + 0.015 );

	//hair colors
	//0     0.5   1.0
	//c1 -> c2 -> c3
	float4 ctmp = lerp( HairColor1, HairColor2, saturate( g * 2.0 ) );
	ctmp = lerp( ctmp, HairColor3, saturate( ( g - 0.5 ) * 2.0 ) );
	float fLum = Lum( ctmp.rgb );
	ctmp.rgb = saturate( fLum + ( ctmp.rgb - fLum ) * 1.08 + smoothstep( 0.42, 0.80, g ) * HairColor2.rgb * 0.22 );
	ctmp.a = OutColor.a * Over_Alpha.y;
	ctmp += Over_Alpha.x * float4( 0.1, 0.1, 0.1, 0.0 );
	return ctmp;
}
]] )
