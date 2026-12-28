Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497103;
	b=o5bYWL5mDA5SHJvtLL/Ok7wInZH6qt5bdQtFv9gobb7n05RtgIIYv3ffW+igKknI9gPZ
	 zDMpf38lKOpyhvCARVWjEKBUCEZheNUnvRgt5zpudo23gFLbjnRuxMFQUuK1OaoS4T1dU
	 i9wR9TQorF74AallXwdbhc+U9CR7Ilz0NHHEEqj5glhDplMQ42cmQJDyMG6FJlbxsGmYk
	 PM+R7HGJ+Mf16Gz4DFtknITmBYBFJDljXJfc3N+f/FilGo9mRVGumpmsZ/KCK0pAKQVlY
	 msRj/l3QQvR2NyQc7lYstLznCMfQju94sCSOEcoP9aJ1fHUSU1gYLLXyGIrl1l1cUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
	b=nMKpf0v5t/pCV5YpT1Pre7N1aoOGmuuCsfr4mGQ6XywaIG0GSfzupOTxnuQUuRTmpCOt
	 ah/qhC96KWo8WqLjaIzKthylj66u30Ff+EDCquRNu5W4Amghq0mOaDVpwSbuX/oEs1bS6
	 t56sDv6Lxsg2sD+ABDFvWGz8QEohv8egRwka6G4Rueu7bOAUpTu0LxkmeY5vaDCQM95xd
	 HD3TXS5Cr1nO91NRqFcle3ln+B2eC8EtjFvHNGUV6CZro8QomgJwDD6/7c1r29YHillDP
	 JhckcKSkK2/sLXHyEzSppqR+5ympeWbwRq2anD6iK/9g/VH8QqbKBttiizDNrv3hTeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pz+5mhh9;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C75606A31F
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 22:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pz+5mhh9
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2981842a12.0
        for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798497103; x=1799101903; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
        b=pz+5mhh9gomr4bWwBHn/3v3jbqlS+TBPK7uAlqir9Oz6kAMdWz0TqzfhLBzYh+AEA4
         0Ww5bihqy7e/C4ekdDjEEqsUAUCs5Ys/j+8t29jCKp8VOYsmkpy2sMdz2MrLbJCpTrmi
         xWWeS+2K5xyWKiZvu7eoVor/sQ1hGii6n9pWSOsX2/Ff5UgNm6fxxQuE1ANHFQxt5NAw
         Q2dA6bm5MhmkK09aKN6YCSue40rdwnuVcS7NhAA/VyJ14EudlmerNBfuPeEMJMRdoL2L
         sL5MP5JzjYXpaGvT5AWxx2CgX/Zob4VsMPaJIbwzHzx/AH3KjCSfYZBme4RG9X3llKvC
         rDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497103; x=1799101903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
        b=rZxkofNTTLRj+wHdDFQiBDikqezSD2Tyey7fs05gGO9y77F9Sf+bnI9yndX6k5YSQ0
         1hf5UbdaxOkOluPiA2aeDy/99Vlti6yT+95r/do6L3N+86kGpSWEaKiLDVkTYtRy7bvK
         Y6DN+PIdnyPupJ183yQQFp55EXJDt4shKuVKSh7tl9tvizt3Y8+xkXa4W7yN1vE0SSp/
         vTD6SzZqajx0VnGkGtKrdG/qelm6TBCp+bvWvyXUBsSa5OzONmZXMGn1VV8EnQJ9XFpV
         AFJZT0QhBmOkuHg+e5cLjKQ9PZXn7UPSbOe2QcylDv10VK3f+aFp1PZivtSkoChtMFZ1
         GDZw==
X-Forwarded-Encrypted: i=1; AL+hErHo8gGYxK37VXqfSkob3lG/C4FVrkYZjsV6bXLYk2uahe4ddOxM/yoY5qehWT3qSr66XTSa54lyFQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSuCbimvFdB2z8xo3QIW6xnWE6+RjTzjXB60NuBaPSLH3ATKYu
	imF2356HNJzMgIA2SPdntSUS80qy+7WZDXJJRquymdtqtzOJGW+XRETw
X-Gm-Gg: AZFdTZcmbuIB5M7fEKUa7Qzqez5DwvvDDYNYtcpoFUrfgHsSuIIwu/MMHqoBAEsSr/9
	bwzHY5RRcYpesKgZXbOguNjTYnwK/Xm6XnQM7445DA6JFciuzSQrtN0WstIuvKz917UHr/JN+MX
	TSBokpUYe/ptPoavg7kNkdsNXjcsLgvqU1rUtWXKCd60Ggv33tygc9TitpokFykdQ2vhtZWxhtt
	jjfBQ5ZYM6nzZDj4y/5oqsjlIL3U4CApHfPv+9QlJBaj3WEPAOADQIBWsgXkhuiBWi3YzFglFlL
	p5HzsC+yhTTNiy6pt94J9XFCJ4E4lxCQt6jAa9x5XVGiba6Gj+Yy9OmXt88vLj9uS3guT+rF8L1
	OLonApw7IyhFNnUbePYRtJ7xU1/w2n0W5c//xwU1828f01Kq4q4LzSLyaND7dlp8AlQA8287S5Y
	6oFVq4rsYYenym8kY42vR4F2ezd/1YirEFiEf2/1k1He7NAK9lMhlCKKGzBUFop6FGHUPUpQEeZ
	LpPaxI4fcHW0t5HSkNiPgxC7MHoFMC6VITyXKDJTyeD4Snl5mxLGWsm76ncJLFS6qLoeJzNj41J
	RZ+h/RvqSLv4ABronYzxgho5DMiG/UbAwRTly2NduuFHTSh1ru6CTp9Z+kU2iw/LwO4inA==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr17919830a91.8.1798497102757;
        Mon, 28 Dec 2026 14:31:42 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm25475073a91.4.2026.12.28.14.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 06:31:07 +0800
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
Message-ID: <azLjDS0yWjJaNpmL@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
 <azLgK88XQBQBtgh1@inochi.infowork>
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
In-Reply-To: <azLgK88XQBQBtgh1@inochi.infowork>

On Tue, Dec 29, 2026 at 06:21:44AM +0800, Inochi Amaoto wrote:
> On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> > Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> > controller drives the orientation mux autonomously through its DIR pin
> > on GPIO86, so no orientation graph is needed. Until the CC controller
> > gets a driver the port is limited to peripheral mode at high speed.
> > 
> > Mux GPIO86 to its usb30 drd dir function. The group sets no
> > drive-strength on purpose: the pad is an input, and setting
> > drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> > domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> > the same bank require at 1.8 V.
> > 
> > Tested on the board: the port enumerates on a host PC as a high-speed
> > mass storage gadget (0525:a4a5).
> > 
> > Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
> >  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
> >  2 files changed, 32 insertions(+)
> > 
> > diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > index 18d299b0f7fb..3a072090ae88 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > @@ -375,6 +375,25 @@ &usb2_phy {
> >  	status = "okay";
> >  };
> >  
> > +&usb3a {
> > +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> > +	phy-names = "usb2-phy", "usb3-phy";
> > +	maximum-speed = "high-speed";
> > +	dr_mode = "peripheral";
> > +	status = "okay";
> > +};
> > +
> > +&usb3a_u2phy {
> > +	status = "okay";
> > +};
> > +
> > +&usb3a_u3phy {
> > +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> > +	pinctrl-names = "default";
> > +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> > +	status = "okay";
> > +};
> > +
> >  &usb3b {
> >  	phys = <&usb3b_u2phy>;
> >  	phy-names = "usb2-phy";
> > diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > index 94b9d6698265..81dd3702bed1 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
> >  			power-source = <1800>;
> >  		};
> >  	};
> > +
> > +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> > +		usb30-drd-dir-0-pins {
> > +			/*
> > +			 * Input pad: no drive-strength on purpose, setting
> > +			 * it would rewrite the bank-wide IO power domain
> > +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> > +			 */
> > +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> > +
> > +			bias-pull-down;
> > +		};
> > +	};
> >  };
> > 
> > -- 
> > 2.56.1
> > 
> 
> I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
> as mux controller, and the type C port will has stay idle if no
> driver for this mux. so I think there is a node missed
> 
> Regards,
> Inochi

Sorry, I forgot you commit message. Please this noise.

Regards,
Inochi
