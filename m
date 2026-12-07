Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612212;
	b=JV0WpjRmMrzWk8GYDh79aZsVBcpjkfRPEdKXdsTYOcUjCScRkgbBEi7vG2SsYKMtF7z8
	 FIuVQlee+O67d3tRWg3LEjN2bPb0fok7GikUevF7sZfS8YsyYYmCm42gxpJkuLdZmx+E+
	 b3wwv0gn2+nFgIIsfogTFEEmpBsDt2FyiXh8yJYAHZtTnUhV1UI6Gm0nsfbB2oFhrTj1/
	 o18RixuTFv5C1wpHfcRlwQBmY2hvLcwUxR5YKWA1Tb/m+z+zjmam6WgIRg6cZXnfG/61s
	 p7KhgiPbz/tvksGp9xhrMVXK6QiFrTqA14f9jEytO8M1J6H85lmnaFZSqJhhcqrHmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612212;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u58+zC5huEnV9hekXQgET8UnGmyZExUCGXP8UpZWlds=;
	b=x0jAIOaM2jUy6KsNWidX+p4n7ZiTamIWacsufy99ni25ENo5PxQKg+c3MfJdmlejSwkW
	 ejP+Nx+2ANQ8VA0icy/qgV0YYrRLp+IZpHF2Cmy4wwOJOSGkhljYcta8ahRJwdYfOtr+R
	 EVqjmLQQ84ki71Hc+866NIsFHDZRF1EQ+vzcSK3cSgwfAFNl6UxXWScyR8i5szXWi1KTb
	 xVvrGWiUhVjF6Q4chUl/dDJr6f5Nh1MZ/+UNPgv7MqFJe5SqaFb3AueN/OmUA2matYzbM
	 C8tg25rYEBCXX3Wv+io21rwyav8STXpNabU6P6EXBS4LftzZO/6j25hw01LKjC9Yo6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No9KdJoB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AEB606A321;
	Mon,  7 Dec 2026 02:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No9KdJoB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6FA1F00936;
	Mon,  7 Dec 2026 02:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612212;
	bh=u58+zC5huEnV9hekXQgET8UnGmyZExUCGXP8UpZWlds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=No9KdJoB+tLfN2LB/t2zdPeC84+T237TDRdiJL+Z+TSkShkAgcqtj9XUi46vG9qm4
	 m0R3ft8JDMBde4BvgxGedo+FD3QtzgthCpmV0ffn3KPv/W1j4LGWhDWKN10ixf/Nij
	 +ql0UOfGToe/IBCksho77ZLteemYUwgACW+24vwd9Vfo+1BLqe4BMm7EVqMqmxPN/X
	 R6vArNc3Fd6kYghLkzi/yWfhx8C72kBEfKkCdCGXXVwC1ZlPDDR9uBWhC9Qshh+KxE
	 BklcY03Fd1x1COYXsvAhpQyro5I9LJMyVzdJ5fw1lEEe+VbNAuNJqirET+1pws6SGy
	 UK+HNk7LtenzA==
Date: Mon, 7 Dec 2026 02:56:49 +0000
From: Yixun Lan <dlan@kernel.org>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] riscv: dts: spacemit: sort nodes on BPI-F3
Message-ID: <20261207025649-GKC107080@kernel.org>
References: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
 <20261202100001.1278152-2-amadeus@jmu.edu.cn>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202100001.1278152-2-amadeus@jmu.edu.cn>


On 18:00 Wed 02 Dec     , Chukun Pan wrote:
> Sort the nodes for DT. Also reorder the properties of the sdhci0 node.
> 
> Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  .../boot/dts/spacemit/k1-bananapi-f3.dts      | 56 +++++++++----------
>  1 file changed, 28 insertions(+), 28 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> index 32b62f9522e9..4a9f8b0aa326 100644
> --- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> +++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> @@ -166,16 +166,6 @@ rgmii1: phy@1 {
>  	};
>  };
>  
> -&pdma {
> -	status = "okay";
> -};
> -
> -&qspi {
> -	pinctrl-names = "default";
> -	pinctrl-0 = <&qspi_cfg>;
> -	status = "okay";
> -};
> -
>  &i2c2 {
>  	pinctrl-0 = <&i2c2_0_cfg>;
>  	pinctrl-names = "default";
> @@ -366,6 +356,34 @@ &pcie2 {
>  	status = "okay";
>  };
>  
> +&pdma {
> +	status = "okay";
> +};
> +
> +&qspi {
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&qspi_cfg>;
> +	status = "okay";
> +};
> +
> +&sdhci0 {
> +	bus-width = <4>;
> +	cap-sd-highspeed;
> +	cd-gpios = <&gpio K1_GPIO(80) (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
> +	disable-wp;
> +	no-mmc;
> +	no-sdio;
> +	pinctrl-names = "default", "uhs";
> +	pinctrl-0 = <&mmc1_cfg>;
> +	pinctrl-1 = <&mmc1_uhs_cfg>;
> +	sd-uhs-sdr25;
> +	sd-uhs-sdr50;
> +	sd-uhs-sdr104;
> +	vmmc-supply = <&buck4>;
> +	vqmmc-supply = <&aldo1>;
> +	status = "okay";
> +};
> +
>  &spi3 {
>  	pinctrl-0 = <&ssp3_0_cfg>;
>  	pinctrl-names = "default";
> @@ -421,21 +439,3 @@ hub_3_0: hub@2 {
>  		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
>  	};
>  };
> -
> -&sdhci0 {
> -	pinctrl-names = "default", "uhs";
> -	pinctrl-0 = <&mmc1_cfg>;
> -	pinctrl-1 = <&mmc1_uhs_cfg>;
> -	bus-width = <4>;
> -	cd-gpios = <&gpio K1_GPIO(80) (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
> -	no-mmc;
> -	no-sdio;
> -	disable-wp;
> -	cap-sd-highspeed;
> -	vmmc-supply = <&buck4>;
> -	vqmmc-supply = <&aldo1>;
> -	sd-uhs-sdr25;
> -	sd-uhs-sdr50;
> -	sd-uhs-sdr104;
> -	status = "okay";
> -};
> -- 
> 2.34.1
> 
> 

-- 
Yixun Lan (dlan)
