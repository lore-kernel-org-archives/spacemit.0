Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078176;
	b=QOb/wl8ubAvjTAGrt8BJo0VT+SYXUpg37GO69zekRuxPKzxNN2R+r+w7SdNJqYcLdnND
	 jI1g7QEkO8dFMUbPgppcRe5iJT3FJQs6CjzUFcnUO7xCsFt7re0PJyTGVTXnY3MISwBeb
	 9g2EvYJAVK3HsLNroDHd2nnb3yzV6O9ApodDJ/C+AY8BQHkBrwUwkxWCYIT0kz3GNjaAe
	 NvnCeJDRjId2n1h+PsJpZVAYlAbwD2pdMc7lSw/CNDGzEDBOHHKpzzGamcekEmtdzWBCl
	 vJRdtZdnk8K9oeOJIYjOA97Gn9sjAnQpWkVFzwAE7bfQdgEezDooTm6pPzonNj3/N5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
	b=fK95upU+eoN4PSbTHIX+/K2KonQRVlm0gFk/C94b4IsweihO/KdP6w9zpG/jTDpB1E3f
	 JTqYcMKBaqMN0QoZgxo7nNpWU4bcyPlgM95Ei96O5MEPS7vZYKE0Jw0yCUvOM4Ulr1MDm
	 ohFI5EII8SRR3y+wAb1UQdRl+aAbRsDDrxj0+68JhLoCNeP6jaDz8tHnJmvg/tsygPYlf
	 RmzyYjvSk9XLq3xJ1dGjzrLo1DbbXvVppa9qzC7Mq/EMnbMKyZ7RnbtVRXex0JqVqNsM/
	 Lm4pyQiUaIv+I1iu91Sbpa/2OSZsHaexIQxbTL1SE1N+x6WMkzrpv+0U1chm2Eax2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNNtvl5W;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26DB606A31D
	for <spacemit@lists.linux.dev>; Sat, 12 Dec 2026 12:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNNtvl5W
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1006568a91.1
        for <spacemit@lists.linux.dev>; Sat, 12 Dec 2026 04:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078175; x=1797682975; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=zNNtvl5WRVq8/Qdnhz/NR5xZMiR+pIBFXTdkoZW5oNTs7fUsjRMotlOhNaGnz783NK
         /sKE7g93y3gHJsFaSLf9hyLca3awa6VyRPWt+O+pTzOnmRXlw9GlwQjv3eUE48/zbkxa
         61i7/7tTm0MAkRhscuACBSpmYhzumvJME5xNlXTtsyZLgUNHOLArlyg1QhK2AAz9Zwev
         cfsvaRDG/oPxnD8XLbEIXomc3aajEXP7nvdrXuF3lRQnxwcc6rtPIKP7sxtAK8mWbPUw
         igiv34VIYn9t99Kw//ce2F7d3cUiRycpJZeidnA26HXEnZnbzZizYsbrbzdDUKtI2QhU
         WzZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078175; x=1797682975;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=XrsfVG+avvdhZz1TSmMV1PksTp+p9gN+gJ/rigUwHr42TbHTEyU4W1u157qyauhrM2
         3T2/zqWAN2+B2SxByBEZVkrffOyi36GyW8mchdpGgzPaFEepwi38WQCJi81og50IYURl
         hP20myTQEXj2q12L7RLHsYBm8noU4hlhJGDV/LXvCB7l3VSJJB6p/6PXdiFzrDceDQfU
         w5tCw0wxKdcREn9n1fuGptggYTL7IiA7QJZz5PKdPvObuaPW40BCOSQARBjAERf52x6l
         A3vRJ34yyUuL7Pyli09L3Ikrpri0UNndHZosPtl9ZUjE6EUt/XW5BsaALiaVEk7UQ2Hk
         IF2w==
X-Forwarded-Encrypted: i=1; AL+hErFl8196a0vWemipvxqaQuxphF8t8aue9oEOC6zkMPJGQVV4QvVsE9X2oyBGQNIQZ6afcQJ92DdYHA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNL/eq7eEvvDFMzHC8uvUitpcqaydLIZGuH9PZnIjiJGYHa5c9
	x0mlLiGNOnp1Z08acNzoc9ar3jtF3iQZvpK7ZoALW6C64t4Ly570TPoV
X-Gm-Gg: AZFdTZd7PKnn3eirCvWUCn7x/uaU/2rRW6lUx+trpcShwWEGQ5DyPWIS6tVV4hB+ikK
	JKMJIEIQIo/wZGqUH55d/K72jPGcPgwbtFH3QX31pcH6/avyhn2wB2dvkS9zcai72yZVCqUKwSM
	6S+GUg2ybZqosv4U+OIe8Kwye8q+hCh+zqHftkmEv7ZwDQjJJChaKRYv6pn24uaSMMbxmijT8Qh
	JfBSIYvQB62cqszoFjHnBflwCi2VoqFzAdkZpUdvkGRWxRv5XWmgBHK4AxOpgGdoBgxoTdy8jK/
	T3+Wf5UjOsT17DTyM3VrHjs/wVmRrXEWrfDi/sfp2WlqUTyY+0J/Oa3umC+Gzw2k3/NQ/53AxLa
	muz9FdnR4IRrap7lAT90JSlNE+3cqSq0NzGy29s9X3rJo842jdbYls+Wf3DbZrlP5Prb5pCLK+B
	70t3IHz8ReJM7f9LF3lm0pv2Xq1nk9+F0AWbHj1TJHQPNhlcBvf7iIrYRPeELYmNa1ekMG9FXO7
	QzWUcfxmPje8A9mUtEVUpX5fACYqqXsJXMhRufMJvdyF7PF5dKXfRbRQoNlk8/8X94YSEU3zmjI
	5f2Ia+vHDAPv6WPJXNqV7bIqbu2gTh1D71UID6lbG0bLZAs2
X-Received: by 2002:a17:90b:4483:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b8e071d6fdmr1322075a91.53.1797078175319;
        Sat, 12 Dec 2026 04:22:55 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm8414395a91.6.2026.12.12.04.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:22:54 -0800 (PST)
Date: Sat, 12 Dec 2026 20:22:38 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
Message-ID: <ax08bI874Ay4LxMT@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <179683476550.82809.2664220943021474413.b4-reply@b4>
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
In-Reply-To: <179683476550.82809.2664220943021474413.b4-reply@b4>

On Wed, Dec 09, 2026 at 10:16:05PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > Designware PCIe IP with extra control and external MSI controller
> > (IMSIC).
> > 
> > Add binding and driver support for PCIe RC controller support on K3.
> > 
> > Since v5, multiple vendor fix are included in this series, you can find
> > in [1]. And this version required [2] for phy bulk data support.
> > 
> > [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> > 
> 
> Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
> Since Bjorn doesn't do immutable branch often, it would be better to get PHY
> changes merged first and then we can apply PCI series for the next release.
> 
> - Mani
> 
> 

Thanks for confirm, Let's wait for the PHY patches.

Regards,
Inochi
