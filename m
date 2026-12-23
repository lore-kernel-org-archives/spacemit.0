Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007750;
	b=E77T7JI/PzBFYTmtyvbGcx5vha1ECz6/5mshdsTOtowhYL4P3YtALPxPS55j2FP/kFIO
	 bNyahM1Y5MZqg9+M1cXQTd6AAX+G8nCAIDTpJPHArZiwL0W4k+24P9xWdyqO4kmbMlE0M
	 zI+SzI2Xk4zfdp+4ZlxScGqX4nhHJUhOvVsogvzKgBj1pFfK9NOg3yrbzR8bb5jNJ/wro
	 j9gW/WOwupBcZzkNEg5oANvqaDh5TtSr7bsx1goF4DEq3oEsjtFEABps+tNJ/nWEgkd9c
	 j3fYhCXwkcnfSdDOnE7XFR5lTAZ5qRufWVp2ddIRKN185tu6UhKgnIW2Sl5MIBWsUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
	b=OjN+E0rLGaiunkfX7x0EShImxqFsZfLJ2ITp0ezDnj/znDqaFJVnRGWNfr6ojmMULFoD
	 eQoHPFdu56ESwYebdpZDRV8bjYIp5rvRFXccT+Wdsi/FWT7ZZW+FmKFH8gku0TEpWWV7S
	 HdFEH9L4DvttcDJvZfnk2pYsJddzV5WypjhxGAj2J0vs7XtP/TNoDzUyLaW8eTbU2M+VD
	 bWb+Uih0ulRIMlYjtcwpX7BrtxnjDTZ4lQ+XypDRdN8ZaHq1kGXIHAV6NFLZT8VxGTqDy
	 /D3mt0CKJw8baNejs0wyNaDxdYUxsti73oArZWp/G2fP8y/uOLIF7xT0m9D3HJG3J7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vt0TcCtl;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E7B606A31A
	for <spacemit@lists.linux.dev>; Wed, 23 Dec 2026 06:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vt0TcCtl
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f720af013eso10596435ad.2
        for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 22:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798007749; x=1798612549; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
        b=vt0TcCtl9MZyqnbIhWvsfNJCLelAF3J2LVNXFWytRp+dJKZTPB2xyipzBUjJ4VCgLU
         a2MDoMGapTxYq4AeE8qIy4OfQUTXxw57bPX0bJTAsGypJ0yY/qICNsSEjH6oZB9oTOVH
         SCDQdgVCNzF6pglH+0awpHYdcmFQe/Q/G4juNBOGRa4YM1akD7/bydTGxdTP3NVto5U0
         2SYXjSZi5/PYzOCF2K3Xy6W/X7BtifMrRsww4XnXHP+OFrAFGXVeQRuZUkEiZQ89+yau
         ctb0eQt83RlO9Je5dgIcQB5d0dhwSh7PtMHJim3bC2fwMKWGOxjW+Y3tHza4qH9wi7H7
         +PUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007749; x=1798612549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
        b=APmjrLvovU9TGPSJlwpqCf9fndDXBC/jyDKgWiFWlNMAYu74CH3qByMEnaG0UcHlDU
         AKNh2iLdO53pzmfcgMwKkVJU+ws9qt5Y8ov1g+kl0q+Onlr9WP3RUNDosKseAX0I5JhX
         TJjlnd8e0INfFKi+9owGWxo3bYyr9zHGtFBWv/7IoLrOkw83bD967cgCk6TIPSFJ/E9M
         2Gku4K/U941RX1ASSJMt0SVT4n2+6ZlQlsVaYqeYzxGJSOPkObk0dAoF8wv3cnpZA9oA
         cGm0jwrNfS6gezchriM33uNr4oRaAMT5jxv/lcP+xbljNDdENTNfDq5/eCGwPIRAgYz/
         fq9w==
X-Forwarded-Encrypted: i=1; AL+hErFLVXQYZCy4oAhYR8ZfypTON0rWYT4PXUhqhSohc+WRvboTMBMW9UAnQHcg+tTc+HcUHoyZDL75dw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9nTkVRIcGIeOIx8rIKBFETnVf4kn/y65GYMTkJQp87GIbkkKm
	mYQ2/YIp4dtqCKKTVsZo9tTAezQ1bfI/QFTjNmOv0pA6HIWEb3l+2fyV
X-Gm-Gg: AZFdTZfsosYvaXR+PvmCCAs9EH5Gz7GwfNyd/Y8MkPafaEZsRswKbo958xRTQxdQaYp
	5+0AUprwU+xRxWK6A/mxDWH2FlPsxUaTtAtj2et6RX8/mBMdtjt7p4C+YHN2KSVedqK66cuCGWY
	5aVbiO+xJVr4gY7Ry0KBl+NnbcuFiE0JJI5h6SdPlA/OiRxbi2g/tkoUr3oFNqH3mJwMDqm0BWd
	18zQqygO4hUWd3TLEpwSUdUQJcf7RiQc2p3prIcbH6nktj4t5cJyiTpRty0bICJAMA7zc1ZH0V0
	d4+F9noxZidI2RwTAvbW82W00dWO/peYyUN9z3y6hH0oBQq0blWaJjqQun/sbHAdoRxjUVfHa4j
	BTQB3mRBBRKMZfvwtobP+whq1M0ip0wJ1av17FQN7SG8T1b/GNxnQMhKzccqkGjv8ujjHTU19td
	NKkqlYPty1RPM3GsoFxPz2p/XUb8xSChLpt8ZaGwnETdZd6C03PLuJvqDKZjI1wH49Fuyldqucc
	oCGhhX6bBmcsD1/FejVf+hoAOpczaG95u6uCRKbYXwdRBAUcvtaEC2LT6IH4hcHA52SvcKAGRkQ
	AcN/IwVbza+b8Jf+TdsJhBTEscva/k1Dxv5cUWUJEHVfwfoH
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr3760841a91.46.1798007748972;
        Tue, 22 Dec 2026 22:35:48 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm21573489a91.3.2026.12.22.22.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:35:48 -0800 (PST)
Date: Wed, 23 Dec 2026 14:35:19 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Han Gao <rabenda.cn@gmail.com>, 
	Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>, 
	Inochi Amaoto <inochiama@gmail.com>, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
Message-ID: <aytqZxf5k7F14546@inochi.infowork>
References: <20261222100347.4022361-1-rabenda.cn@gmail.com>
 <20261222100907.4023978-1-rabenda.cn@gmail.com>
 <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>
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
In-Reply-To: <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>

On Wed, Dec 23, 2026 at 10:33:03AM +0800, Junhui Liu wrote:
> Hi Han,
> 
> On Tue Dec 22, 2026 at 6:09 PM CST, Han Gao wrote:
> > On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
> >
> >> Hi, Junhui
> >> 
> >> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> >> 
> >> > Hi Han,
> >> > 
> >> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> >> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> >> > >
> >> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> >> > >> the ACLINT SSWI or MSWI [1].
> >> > >> 
> >> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> >> > >> Today that is the IMSIC, and with the SSWI driver built in
> >> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> >> > >> 
> >> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >> > >> 
> >> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> >> > >> the devices behind it get no interrupt.
> >> > >> 
> >> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> >> > >> ACLINT SSWI specification was never ratified [2].
> >> > >> 
> >> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> >> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> >> > >> MSWI enabled OpenSBI reports [4]:
> >> > >> 
> >> > >>   Platform IPI Device         : aia-imsic
> >> > >> 
> >> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> >> > >> device in both modes. The MTIMER node is not changed.
> >> > >
> >> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> >> > > marking it as reserved?
> >> > 
> >> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> >> > may provide a separate FDT for the kernel rather than reuse the one passed
> >> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> >> 
> >> When this DT is passed to OpenSBI, what action should OpenSBI take?
> >> Should it simply ignore the "reserved" ?
> 
> Yes, the current OpenSBI code simply skips it. OpenSBI only probes a
> node if status is missing or set to "okay" or "ok". And I checked the
> code, there is currently no fixup logic for ACLINT IPI devices.
> 
> >
> > My point is that OpenSBI should be the one to decide this, as whether it is
> > accessible to S-mode can only be determined by OpenSBI at runtime.
> 
> On K3, the IPI functionality provided by MSWI and SSWI is duplicated by
> the IMSIC. And as Guodong mentioned [1], when IMSICs are present, AIA
> uses the IMSIC for IPIs and makes the traditional software interrupt
> mechanism optional for compatibility. So I personally think it is okay
> to simply mark MSWI and SSWI as reserved.
> 
> [1] https://lore.kernel.org/linux-riscv/dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com/
> 
> Best regards,
> Junhui Liu
> 

Hi,

I think there is a semantic problem. If I understand the case correctly,
it is better to mark the device as "disabled" instead of "reserved".
The status "reserved" means there is someone already occupied this 
device. In this case, I found no one does this behavior. Following the
"disabled" status is more accurate as the SSWI device is not available
when there is a IMSIC.

By the way, as we can not use SSWI with IMSIC, removing this node is
also a possible way. Just as Anup suggested.

Regards,
Inochi
