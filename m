Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496545;
	b=Q5cz+rgvvVhoaLizbMLXMh04oOS6XBpqtSiSi/aS4PodQoemx798wRgIyoGyEDqrGVu3
	 H5zaCyw//+yFJfnJR+Q2WimaiOp374htRIS8wesjqAHdIPPDhPQJuofHRGOE2iF+JA6JE
	 m0yAEOh55+aL/9rIzVIKNjIvVb4iSqKKNiVltoZvn5yJl9ykWhnn2S8BfudB4G3ad4jDl
	 c0yqpgI62s38Q77RQKJ7i8UO77VnEIxtyWJ8XbaFgUpbJg4eazHC4nwecG/t6m/RTZkOe
	 OHNlpxnYXsU/H3cOu545Ld6pd5PV0RRhPjazPhAemMCpN6sg/FKuKNw5K7xihITc6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
	b=DxgH2ybqunOj80xrepsR5EoFEkhQNf1mQ5OWVi2TnAgx73Uq9WepOfZVbgz9mDu/RB2b
	 f0aR6fSmtYNB0R9edsSxNYyVmb5V3EOgTEerqSA6bxf4/swpuP5sFy0xF0C0Jy+0x4WCL
	 Ev0WJL+te4BWwKe9mkPgQ6u5IpipPwsGDsheKgl5kH0lcKIH8STJq3IbociILW+prQKMG
	 px9T4JmCM7mdcuUc9KhbrMA8iT5HhQmIqRy6qflzbbfflmFrDUaIdwZPE9XIlcYzb6GIp
	 j0ZEY1L0UomzyftRccYnQl5uKeLwmarAlCwzBls8PPdf+Xlp22Vg8ubMXs0aX008eXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPLOGkV9;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D74A606A695
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 22:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D74A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPLOGkV9
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f596345d15so28706425ad.1
        for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496544; x=1799101344; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=zPLOGkV9r+KYJTsmhXcDT9gKtsLwTTUkjz8zmitzXD6bpnAtXga8GfAykuecYVoRhv
         eZshVxVRMsA5N3FuL1e6e7JOeU1pKUhOaxF3jHmLDO7fVTN/h2jXOKRYJSyTR0+Rsxn6
         gpchTzu/AfmM8guEPKZw0t8IpEwML99bKAtjqDwN1G2yC0AW+HurmycgAyE6LHX101Id
         JWN/JQ5WiOvTcSFXuTaFvxEENxtxCDjkxMvf1QozuMEqPbLolRRG415Q0C4pE16NvBOM
         Xm5KusWRPD2EUILlFXC8Gv1R6dzbLJcZXjCjIx/OkAVVU3ILXvyw5xfAi9879b0UDIAN
         54mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496544; x=1799101344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=A5CI1ao6MUDcFUroBvZRRhpjwqzy+RBD8s5o8A5oiJlVHXXMpUMTJmxsecp1QqfKpz
         suZ7AcLVs4VaiqbepRsnx0exp6wHdReWu0gZ84pWm+5hbpZwnbrwjrtCw4uOqq7laCcw
         pQ6ooATMBlXP7Ppu/VzsYUmRjihOmxKBuVrkqGFOuRtRA+o8vsiCbZOuuydg+qUC/lZn
         f0IDARM8kNVq0TDvCI6yIvThnvNy0ft0Q4n0Gjnfc3ffUcvAGToKZfi0Z/rnBSJhMJQh
         eOf952qhL4QFwZnXHU7lDUOM29xNllhqmA1oumKcJmuqshsIQTRr1XrACud07d9LxFvx
         VKgQ==
X-Forwarded-Encrypted: i=1; AL+hErHM62S/Dgx+YCsgP2nhmZxpF/BQzkDroLeya7bO5//axVba3MhiPaLxuP72iuidUsNd7bc7+QmQLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFf+VSBpDPzjnMlGK0JwBwyEIELh6Mswl4ndBw2ct27V/UvitXR
	xGqCE/p/tGdQN4uVKpjELLmkhv/HliLqhW+m6XVcvV+RvuaQLV8t7RWP
X-Gm-Gg: AZFdTZfCXgjfQcpOzaLm03DcqGzJC9Z7jzq9u2ugxRVygwHeSUspPEFHRGJTxDdkbvR
	nFRrCNbPzS8ScryuL30FlWhFlqYcNtxluCoI4SiJgUAeNiHXGJ0ZSxlCUxVMBwVdo9oyUlWxHIQ
	1aInn+ZemxY4ZjyWN1uNz5amljLhKqpNox8mhuH/nMeyBnZhaNuv/J/qm17BejMleME13fqD4/6
	NR/nuPEnlf5JSt+nwbt60+l8TKBhofAAd+N+a9+YWaUPvx2ogtcS99aeSNwopySkz/w+KEv3sns
	+KdGOSz0lBGIdFDSoqpU1yHtqfG+Ky740qPbfcTba+F8wWKq9HUxkjz5QxTJC7woSCGJkyohyAV
	sZ8QfQXs7Kq9imNTmpHgdF5Ufj66vbgyyYWKMUVLPk4/9PHhNCIgxMYXFKrJboA8Z98rabJ0qrt
	ZbtT0WoQMYs3cmCDiXQKzRRtnuvn8UV0XDtZ4ahUvHUHQff8EGVz15Y6vVcm9QGxLLcAbPA/I5O
	lQh62OZnFeF6h9N5JUiAd1oCNeOx/H/sZxsRIRX47pibf6YuSYWpujgI0w2V1LPx3T8bhjap5u5
	fD1kvMwYsYegHvwmEaIiMsohVsFekW//96EnRgCRZ5o7HK1p
X-Received: by 2002:a17:903:98d:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f7723259fdmr170200815ad.36.1798496544264;
        Mon, 28 Dec 2026 14:22:24 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm73673765ad.6.2026.12.28.14.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:22:23 -0800 (PST)
Date: Tue, 29 Dec 2026 06:21:44 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
Message-ID: <azLgK88XQBQBtgh1@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>

On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> controller drives the orientation mux autonomously through its DIR pin
> on GPIO86, so no orientation graph is needed. Until the CC controller
> gets a driver the port is limited to peripheral mode at high speed.
> 
> Mux GPIO86 to its usb30 drd dir function. The group sets no
> drive-strength on purpose: the pad is an input, and setting
> drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> the same bank require at 1.8 V.
> 
> Tested on the board: the port enumerates on a host PC as a high-speed
> mass storage gadget (0525:a4a5).
> 
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
>  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> index 18d299b0f7fb..3a072090ae88 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> @@ -375,6 +375,25 @@ &usb2_phy {
>  	status = "okay";
>  };
>  
> +&usb3a {
> +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> +	phy-names = "usb2-phy", "usb3-phy";
> +	maximum-speed = "high-speed";
> +	dr_mode = "peripheral";
> +	status = "okay";
> +};
> +
> +&usb3a_u2phy {
> +	status = "okay";
> +};
> +
> +&usb3a_u3phy {
> +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> +	status = "okay";
> +};
> +
>  &usb3b {
>  	phys = <&usb3b_u2phy>;
>  	phy-names = "usb2-phy";
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> index 94b9d6698265..81dd3702bed1 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
>  			power-source = <1800>;
>  		};
>  	};
> +
> +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> +		usb30-drd-dir-0-pins {
> +			/*
> +			 * Input pad: no drive-strength on purpose, setting
> +			 * it would rewrite the bank-wide IO power domain
> +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> +			 */
> +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> +
> +			bias-pull-down;
> +		};
> +	};
>  };
> 
> -- 
> 2.56.1
> 

I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
as mux controller, and the type C port will has stay idle if no
driver for this mux. so I think there is a node missed

Regards,
Inochi
