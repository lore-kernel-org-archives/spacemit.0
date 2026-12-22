Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916322;
	b=Pa/uzlWYyefPMrIBt6bAqJyRCn1dUXGLTgRgiwP4t7V4OJCa3ayGu2mHRFJmfi3OgDIo
	 I7gwd+3KaVeSqWQF4UbVtMsr6w05sUD9YlwYdoeB6A/c0Nazy2p36tydEDqd1p+K8n+Sa
	 gbc+0PbESA7dKYiJyF7WpBehFaeX6vKEtBCGMarVO80qcCMdw4SYITbKrPxlO8Y4Cdqm2
	 stn+5BQRjTaUh8l0ZM1Kl13/jLz9naNrurjewy6Ejd2vZev+s9m90N7gZX/6cGhFL6Zcr
	 m+yYaOh3uX5skAD1kBNv/evTaJaLB0KTkQEzzPV8mKq1dwAJiQv+it0PTXMP1dWjn3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
	b=ituDAuLG59T0llMUcTfeuSTJQkMPXWT7z7EXZBOvjzg5EzBsZna7EIc5qDz0/pjQ3EHa
	 UmcOuQUeE0HYvOt6FomtM/pEdCdHlfPjlPyFk1tcuZLKoTnmLFyCqOPO6DH7e4BWwS3MQ
	 LOCVR8ScUgt+kin6P/xYbtKo0QSp5Pf3LW9u0OS3uyDS3ZPTzLCYw2G+HPy83grEWTT/y
	 XAC/6qHyFBXQFZCzPvhn7cP+nwg153MFFJHAmGorpnBs+WKkGTUutYpxhzxdpOl5jujPp
	 MqS0yWlyUsahKGTWs/GfH4DBckv1oJ9T4HhJxLuIzp0DJa/MI6F9tkqWPrBEtE9O9QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSL2zvut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7DC606A336
	for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7DC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSL2zvut
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so229618e87.2
        for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 21:12:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916320; cv=none;
        d=google.com; s=arc-20260327;
        b=hWN/nhK4GbphqjE9VZEhilhWMYBkOfsBE7vsW2SGXPBhYXLtoGx/JOtZsAqLicZI12
         yLOFeP2Xj09wUzOm6sOgU91Mm7axigEptr9ypSbzo5k+n9OX8W84z2x14ke2BSFDMAjC
         b0l7cTscleXrAGo1y/4mnYW0H1r31yzZWpwZCzIZKiKGktSXXgBy1bYwDEWT3Vlr9czd
         c+/IOnZcnNErmqOiWXVpTj0iaW79BHpULppDKo4/gtM7cs4RC6by5yqwjCzYlxc1F1fG
         v8MXcyy7rzM7flvxWnWb9vxcf2MMQ9Anlmhe5Tki6Dey+bsrh7ng0ltqcZ0/hg52mo6G
         t/KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        fh=5PCfMmU8uunlFXMN+E9YlPd7R/9bxfqqY9c08yxa2UM=;
        b=s50Vorg62aCC7d9K0pOXvMgRk3bNAMHiVjVuhJfZS188emlUjZM1IMme2P+zom7FtL
         FD3y6aEbd2is8SI5pZnbuFCw3AgbqLM/uVkcKmCTs0S1O3vbrWAja3+EyQ+UqXlC+iD+
         7P+w5NSSYCU2Ajnd/8bhGU6F/NctDlEpR929fGc63QMqUmlYyMMOxTVZ764QhzyC2kQO
         y9KXjxnOiEMwTdqMm2EiA0mTlRmpSJag9iawl3T2aP5UA9X/DxuYffWij2JDByL64smI
         vLhl8gVbljCAGcGR/U/5ZRbcDR9EWiFTOjA89UvrOhgiJgqYRcMoF7hoCE/+8llETbmZ
         ariA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916320; x=1798521120; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=VSL2zvutPZa+K5nLfkjDnPett9I7/MLGbMEA7tzEXKvKarE9FpXNMlKqkJ80mr6fRp
         yGDevOGCBfz6KXumgB8V2mAnTOtp0k3ErwArYnfZLSbxUnPvBM1URHbCalhwVjAwkcWB
         rBuzgaQuHKbhymGINc3FSashhXuJ1t+te0QbkQkdpUJeTg1YruKW9n6SSwMNwJVrPlA5
         u7RtWg0CDJVTmRaNFwIF7JhnW6/VjltmYFqlDO/hS7PlolGDmwN7tCgn8pNWflmeVHg7
         56a2gSPMTZyBy1fLHNcsMWYH6OzSYgVhJEah6BBfSrMr5FVHMPKrciCoVxjqotCTKELu
         452Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916320; x=1798521120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=V7jjnb7vAUpwVmuC75gDSkJF86qu6/KwYpsJ26QHucy2lcnOwwvHwXo0xPpFMWNNZP
         zyzuxB8dbtiW8QwZAf0ZuoM/iuD/KArRZ+Y8v/mnfIxwcKTMye3CpIH4KjMGoHBmeeba
         QonwN7j+OidzWLyDTEVGxPJqRf8cXOuP82F0pNVb5X8+3RXZ5ky4TKT8wwgk9aZBN9U/
         EzqNv6Gx4HzBT2QT/S97MIEBX2fX1JwdscfhYFs0FMeMb6CABS/X2sFx7LbmfrSxdpFi
         NFifaujXaboWwqbsjvnTrnCFV0KSfFrhqYO6hQyAIPb0uaZvM56pnYSrzji4gVrv7fsE
         OkEg==
X-Forwarded-Encrypted: i=1; AL+hErGIfla8TMR3EHJ6Ix7ZBn1ff4hek1By+7YuEnPilst1W8YOO4svkell0lwtoSB7lCEzWubm2I2j3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcdQO7ISIWz65KQ//y4uLQEeSMQd7+yIYrCGEtIwNVsTeXFaot
	N0FW78q9siI8pchFy7v+xm1F9nWyxYU5SCTNJkI1eBj2a5/ThOxUG+VLomlm2+pHTD4DgVQ28vp
	wrt99bNZ4UHtSP2LVr506vz4DmieiY0Q=
X-Gm-Gg: AZFdTZesx5zYlKvO6UIynaJp9vGoSJmI4bWIVDBJVWqANDdKQwTPP7NdAf+841FDD2Y
	lP4b8v/xZ63FIhV5e9hNFF5sDgLNVUFUj/+wUv8Ytloq42wd+7sUrjq8BgcQrmYuKw7EZ+oYBER
	hQw//1uijWH0JW3tMtk54LNVjTnsalyi5jnn6MkN8iee2LqinSm0Za2ePOQmugb3L135syLwW+b
	k+r4zDwktdA/ztW0jozb4g7Cf/ncNEWQwYF3S1nInxPq1xgDRr6vs9+FPLk6VIlsc/AVCEoy8PX
	cMIhPhYsOBiwjuKob2vvccRsyNosL6kqZdfwBEZ4ceCm1Saw5GUKwt5VXnxpJe/R5nAzNoQX0BJ
	5lYvXLIF/IMHDfmPtO9uuVclD8mLdWRqpgw9y6p5j5uJykgcJuX8Ms2ScYVwn0nDG67Q8VIUTN/
	ExaoH0IMOqqkFl0lyy
X-Received: by 2002:a05:6512:252c:b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c5a3cff5a6mr179791e87.28.1797916319606; Mon, 21 Dec 2026
 21:11:59 -0800 (PST)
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
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com> <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
In-Reply-To: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 13:11:20 +0800
X-Gm-Features: Aa3M54r7z4gWA3am8F3TQHOiE9JOBihvwYgmkH3RfRKalNTEYYboG7sO3SA5gMM
Message-ID: <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc, hi Changjie,

> Please discuss with Liu Changjie why they chose the fsl,clk-source
> setting.

Changjie, your K1 DTS patch sets fsl,clk-source to 0, while the driver
defaults to 1. Was there a particular reason for choosing 0?

I saw that you tested K1 against a USBCANFD-200U on a real bus. Was
that with fsl,clk-source = 0, and did you also try 1?

> Note: with loopback only testing you'll not find most of the clocking
> problems, as you don't have an external reference to check if your clock
> is correct.

Good point. I also measured the FlexCAN TIMER against ktime on K3
and got essentially the same rates with either CLKSRC setting.
I only have remote access to the K3 board, so I haven't been able
to verify the actual bitrate on an external bus yet.

One more question about K1. I noticed that the K1 manual lists
two CAN interrupts for the AP:

    sys_int_ap[16]    CAN_0_INT
    sys_int_ap[17]    CAN_1_INT

But the address map shows only one AP CAN controller, and your DTS
patch uses only IRQ 16. The RCPU interrupt table has can0_int0 and
can0_int1, so I wonder if IRQ 17 is actually wired to CAN0_INT1.

On K3, each controller has two interrupts. In my tests on CAN0,
normal traffic goes to INT0, while TX warning, bus errors and
bus-off go to INT1. With only INT0 in the DT, the controller went
bus-off while Linux still reported ERROR-ACTIVE.

Do you know what IRQ 17 is used for, or have you had a chance to
test error handling on K1?

Thanks,
Peng Shun
