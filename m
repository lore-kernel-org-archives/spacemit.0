Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947676;
	b=w2m5tDMlX5SdCveP0cqfm9Gh1aBMHB0l3bEPUlQ/FlkphHJYVfDD9KVFddzQeKsFsxnS
	 u4PYaosK5+E4IO13FKUclRfZtPNdHzjY7i7GSX9VZb+V/vENCctAptEyBJ4TOqpVO/m67
	 VPrha2/6ETVPeHGxoTSslSMQc8L3nGXORE5SrAHeyI2H8bmvEek7o4mIyZnHYg1+vnHxq
	 CP6NqViTmzjGr2Us84Sjj1TgzGIfqH4IU9PxfMDbNmVgWo6NsEk56mllfR9NTKDusXSrY
	 WkEfh0MTCTIN+IrsZaYJX8ZFiTjCmLgAHsP75uY6KG/u4JMWWhNRmbyxwzGydUKKQbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
	b=GLZgkFmNcGBUgJ3MEyEE8U5zexZm1SgYFtYT4bHa3eMMtlTPh4M9e8+s3ou58VTdGk5b
	 J25CrFjfGqEpuZ2TzW54Oy+gGiaHjqDwF4+MJi8Q12EIn8UBN1/g3a6siqBpfqxbeaspQ
	 01yJKhcy8jgEy9pkIiko+lihk1l1QRua2sAHTt3znjP2ft2aygmkkuUuuLMr2lmMa6lU9
	 FJfkoEhClmHvX6+hdW62dYAp2zvzvLIaHgJj4VpQjrJ8u4WmkVyD0zxB5xujbVYIkdtir
	 hKqb2xY6qjSOWp7WBYTE3+ij6PUPfJSLtmpE8NVXtV4dHtrlJ1HFEJoiPcqoVjKF5iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntk2SDth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73601606A336
	for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73601606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntk2SDth
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so596307e87.0
        for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 05:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947675; cv=none;
        d=google.com; s=arc-20260327;
        b=SqFYGsV/BkfDKnxKiQ9hH0RYHH1YV9pdOSLDWMPjI4+vDBW1KgLWS8jRGT6XX5sEJl
         A4YcopaZa2CTQ/F/Bo+UFRUwdqsfr4VFNDOfVNkotaW4AHEyDX0okv6CU1GoM80jsy9n
         fohm+C1jLtY77Fqxms2HmW8F5XINsc2Gzx7ECvl5yu/9RCNV/HMXEougpNl0GH6UhjUN
         vJHZZPg5Ghd7KSdmGej0hO8yuE3YC531U7vphFmx+gxqlGFjVOlmCngssFz7jCx4SKbd
         XXqjHmEXIPIq2g2UJPXBkPDxJDmImgpoh1weE0e8EhNPTbZWdjgCZ901GEbiYbtAgxxU
         T4KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        fh=0jt69sh0x1s8rQe22QJ62eqBLdKZdZ5ViXPyXcOIImg=;
        b=dyCDhlKPz1hPDKIJVtZzSeQPcmkbHi96V8rMRUi/09AaG3Xfl3xEPg64bo5dFoGad5
         wsGS9bpDRusvK0eCVivLlpmTN8QfAuKSmrLIsTPK4vb4FMwWUl3aUMdF+m/8ds/uZW3u
         mA16x23Hz7+Glhj72zo4GWOQwituL5Z8QdlYU87uKz0bNpOSRxQNIPCtsM1Q78YYifpV
         KdzAVPdstFEIMwEEghIo9FhKjsvS+L0QRZ/IqgUaAA5bxz9LNfXc5d1xSTzoH3/HPNmG
         wFc61u0BK9g1tw24eF/Xtf6yORIUPro3+Di1JgAY7KtJuPj2q4rsAuLYzlxySh0/t48m
         6Rgw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947675; x=1798552475; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=ntk2SDth0243Vo3QE4Xnn1qq7p6aaHKk/QEOhZ8I34anlmmEr1KaDmoa4pl6tss3Yy
         7cue/xV0LOcrTwqoYMdx4ca9ghYsvtjHNgv2doP9FjA9IKg5dr78yk9fToz6Mq9Igj2A
         OKqnFaAVH+lxi07kdA54iKeTViwn+a05gKP3s85gVS2z1irD9pKI4BboarPJIL3Fz8St
         J8HePLQWRumD9v1LZAZIevRB5EYWPcHl7577K/AXKaKh/KlA6qU+KkMoHWMWz5UdDYoW
         UjBrXEAk5wBDdZ5b6pNhH5RT3g1OawkZBjxYDDSvbMB+7c7ViGEhjvHg06KNeu28Jn8j
         9arg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947675; x=1798552475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=UUh6FdCkxP1E55Zqcsv0hYBMw35lMyvMsPbFbIIuRIY8xXxniNxQCt22ydaKeijhrf
         Bg/Ky/Pz2CHeUJWMHvNEHcUajyQaaxiu+fTOKI/SwXRFmuN7oRma1cC13S2ZrOKMPE0W
         7Z85U/3H5cts0ysnw0Dt6BKbVHjocq9loGAVEjYgXbcxtVf3BmIY+cR4vZCRQAIDytRZ
         wH0Fib75tQ+kE17mZrEwpcNzpJhdPTXk7MAEKnF9XYjYL0ErfUdD4xym0ed3Ixhu7xW2
         /jamx/0aZL1PZ7Zp8rs3uRW8kJVcbJY61KScNNGKrdmp5JR/gEJd+K3cA2mlLQYPUQju
         KULA==
X-Forwarded-Encrypted: i=1; AL+hErE2TQ0dJyTlhsUiB1p1IRWYwNMMMT/vJ/gvGLMXA9+qtTwKVbGnaONzJUhCxvVb56uJBVro5rHS1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8MGO3LtU3TD7zlB5jmAeC74fG86I1dtm9PcAV1eTmo2jPNhaX
	I9HBlWD3Tl0mu9+UV6U7UOzPdR/HIrh/aCgAJBc4eoSfbX+wCP3NwNug/1d8VIwl6yB16rdX31T
	cEPAohJp3zVBcmO/yogiLKx3UKTg+nD0=
X-Gm-Gg: AZFdTZdDMxBzW5suYd5OOocJRCXSq9On8H6jv2wwK2BuIf7pFO8shta9DnfVlVoZF3r
	3NSKLVFYxYpGJ40DyL5hU9k0VDlalFhJuTSXeTC5lx/vWcZ+WZTyew60RHkESZEQmLQ3kZ0TrU+
	k6YXwgYoMtOdKzfOGRhne8dVY0gFlwdTjJbptbnzEln/ofTF12k/4VUwiFVNKVF6M7GBaC40vYW
	HWeNr1Rsas1GwCdH1W4bS9ITkF1eM4Vmqk/c1yuRFHUUpjnOrv2SXye3ejtkqtOCDntyOIrDmiD
	PS4wwTTL2W9mhMN/yqdQbujHIaVGgXL1/rNv0yvWukM6qd75g+aUe84TIDdC/iIQXCqhhbzbCTu
	k8M8gmUnB8fBQ3HBVL0HT8dxPVfiZzWwZ+naRHhsOuR/6K9/d9mEhu0d1Vu82411TiKoX7b5AhZ
	g9TsigxsPddcDi1fit
X-Received: by 2002:a05:6512:10c8:b0:5c5:51ef:2872 with SMTP id
 2adb3069b0e04-5c5a3d2c3b7mr580101e87.55.1797947674343; Tue, 22 Dec 2026
 05:54:34 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
 <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com> <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 21:53:57 +0800
X-Gm-Features: Aa3M54qwfBuKAjhhk7KTdQVk8Bo_bFjgBYnv1LYePaAG7os35KY59w0M3pdfop4
Message-ID: <CAAYdFTfyueOpeY5weYVDn+EMztAr5Gio4NO3jRkQjZbcaFfSLA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Liu Changjie <liucj1228@outlook.com>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks a lot for repeating the tests on a real bus!

This matches what I observed on K3 with the FlexCAN TIMER.
It's really helpful, especially since I only have remote access
to the board. I'll drop fsl,clk-source from the K3 DTS in v3.

Thanks also for clarifying the IRQ situation on K1. I'd be happy
to share my test code if you ever look into IRQ 17.

Best regards,
Peng Shun
