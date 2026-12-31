Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705870;
	b=0Teooq1SE8LIw3ZfUSO6vAYxNuMv2Cqfg1NQ11pDHVaTultucoiRrnClN2iK0VrYFpae
	 w378GzTUAIaZuIqJcRbFvps7+0fDSCT3qlRTD/RHMhj4b55go8iwC8xKhfQ1ebQjsUymD
	 BTeFO48QCXOuAk0aIEvK0o54yOys3IGez5cwb+ZNWP4HyIZyIjHrKOCfh8rT/SehMXUfr
	 fTUNRJnmT2lYd2p/up/Ba3scBorGHir8ptwVU5dRNIHWPwDS6h4kh4bns+tUf1y6so3va
	 S0xKBKEcOr9mH9pID7fO3C3l4kTFxDwEcOzfMNqJsYeEwjC5HNumt2vBQ4fpbVEjLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
	b=C25QQ4fv4WE+PJDwoMI/bc1O3EpWJJHqWS8bPmoMCpkxyeedt2DucqKzM2+iZAibU/KA
	 NZSnUkOr4FUhnHzXS4hkVidAodJYjXQiay03CSZKxTJ1WaL2Rp+YJLI2sMygF8I2Re2qP
	 8Lbz1pMF9ZrKwsiP1zhixA1uhkbTi7q6iSG9yt8IIEGpJAZm2MKIS1ajCdNjp1h3QpMSo
	 szAKgZ3eGSeaN9C9MJ6Yk14co4fzmasUg87MwNqaYo0aB+kaPxsW5oAHzjCwKQgYX8KXx
	 C3h7IN12akbdHLToTYYoPWav5s7QD8W2aqCbJrbiLmVn6FoNz7I6KQVIaH0a7stsO/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nInAxSfF;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AAB606A683
	for <spacemit@lists.linux.dev>; Thu, 31 Dec 2026 08:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AAB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nInAxSfF
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso4947673b3a.1
        for <spacemit@lists.linux.dev>; Thu, 31 Dec 2026 00:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798705870; x=1799310670; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=nInAxSfFgo8SYAooGKPAhd54JvQyp6GuZODQm1qE7n7EKWiH82xkaiyHuaccxU+IGC
         12+79D0onZTclm4kGq3OozPy4LZQSQAC2Jo2TTDB31H71anUFxxG1VBTKWQ6/G9kXVuA
         TYGwh+L9Jy5ePhNy32fs0FfaAwDN02DM3fVuoZUcbKMxqkgTOz7LRSX4RklhmfEwoD4H
         XsaZCqfau7SX2xLLhc0XQTu9awHQTZ8Swji7YZ6Bw6pWTclzAgPdISrswcWr/QYuHDLM
         D6xVBAL6hWv61DNcMX15JVJr08ipnu0OGLsjdboukpIFEYIvFNRG6hOlpbK1MQHkfgki
         7wZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705870; x=1799310670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=uaO8ajzK+9YhIAQr0OZDpLruMtHxHAm1FRjebwPmCgdLE/v/CqLNirH4isZ5zC0nFr
         D8gNQqKj3LLFfHji8KxMviSoLTzfAewGnpVwi3vyFIK8N5b/s6V1H0c+VDy/IVRqcW6x
         veH3NUrQGUL31mswtHkKXqEZvi8DKyp54JPU4HfCzlhWWxrOkz/xoELHVMSOF3gF8jhU
         VCUUnN1h09ngTFi+1ALEg2id0rtEhxawmy8sNKuVvY0P1wR5JAaZfSWrECqMKAbdiDZq
         BA2fQl8dyPbEv0DjaEGi+ByJeteq1QFIus2UaLZKUhZUtgum/levH+BYqev+j4zj+exq
         7ijA==
X-Forwarded-Encrypted: i=1; AL+hErGjRx5LmObjiaq2kCFeg16g66X2z5Ik4pT6NoQgkTUCx27Y158XFgHTmTS8mlQcAbwMYO1IBEAH+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHhvgxcVeNFCqRHQKnDhp8NqzCeAsakmE0THFEY872ggEMf5Ywn
	XhqPVGwloFNQDrVFJViFVvR6BFJX3nlVKomSUOKaB3SZbgg8PE48ZpYO
X-Gm-Gg: AZFdTZf3hIqXSv0Z8RnjSk5T2b51lDq5bXrX323JyQCcI28IxoMiaFhtuiJQ/quNmbQ
	Vde8yvfKTP2DhWy1AbacaM10/Qxa8F7wWd3IPGtCKMMMuwK25FAnrLaWFiEA8d0gUyGY1Atij6c
	1HH8okT7E4k4C+/VHlYBWNuIy5uF8zQchGLw2XeJKgc8vZkyzNQFJWK4cGBq4OW1vbFxu04aHvW
	Rn9A3hkZR7LB5J5an9CISjmAXOztz5XsHPcmgW6+lh2B5ffr6dgjoGtZdq9sD/Ac9W+tJQ9JRY+
	ZIo6FXW277XuJKENPxQbxKtEqiDqAUvWO9sy5zyp/2iZv4BXYt0cKDF5drMdA1MXu+53c49yf/9
	6JhejLjvq45lKxmrwoI4ryMBruTbFOA28a2p1JOV1onvum6F1L16fm6SuyWleItiEJU8qFzAGf4
	0U00PMEI51zItNut1HLhaSrK/oaLP22wpFBCOXTAMRjKSdDG+fLZQ56sek3sGS1lrKbWJlaN+CP
	CEBqwtbXNQfz4L+UkLHawB2mpEllIRezpoyUtml30vs7t5XKIbGDiL12nJ8luYG3Gs2ajlBMeVn
	IxN0zbTO9B0fL9g8rO7WhR/8zUleTQKGFt8ldpfIDHubgj+7
X-Received: by 2002:a05:6a00:21d3:b0:8f2:2d39:683b with SMTP id d2e1a72fcca58-8f274dfc872mr16251254b3a.22.1798705869483;
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm26086899b3a.19.2026.12.31.00.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Date: Thu, 31 Dec 2026 16:30:31 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azYSgIUtRkaLxS-K@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
 <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>

On Wed, Dec 30, 2026 at 02:59:08PM +0100, Iker Pedrosa wrote:
> On 30/12/26 13:02, Inochi Amaoto wrote:
> > On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
> >> On 28/12/26 23:17, Inochi Amaoto wrote:
> >> The phy_ops themselves cannot be reused directly, though. The common ops
> >> operate on a lane group (one mapped base with lane offsets inside the same
> >> region), whereas Port A has two independent register regions (two reg
> >> entries 0x10000 apart, 0x200 long each). 
> > 
> > IIRC, I have left the room for initing the type-C phy by registering
> > two groups. Is that possible for you?
> 
> No, that still does not fit the current model. Lane groups hang off one
> mapped base plus intra-region offsets, which works for the combo matrix
> because its reg covers the entire block, whereas Port A's copies are two
> independent reg regions with unrelated address space in between, so here
> is no single base to hang offsets from. On top of that, registering two
> lane groups exposes two separate PHYs, while dwc3 expects a single
> struct phy handle that initializes and powers both orientation copies
> together.
> 
> >> Additionally, the common ops only
> >> implement .init, while Port A also needs .exit and .power_on/.power_off
> >> to manage the power-down override and the LFPS RX filter via registers
> >> the combo driver never touches.
> >>
> >> Because of that, the driver keeps its own ops wrapping the shared init
> >> sequence.
> >>
> > 
> > Good, this is fine for me. According to my knowledge, the combo phy and
> > the type-C phy share the base things, maybe you code can go directly to
> > the common ops? So the common thing can also have this feature control.
> 
> I'd rather not add .exit/.power_on/.power_off to the common ops. Those
> ops also back the combo driver's USB3 lanes, so adding them there would
> cause dwc3's power-off path to touch the power-down override (0x18) and
> LFPS RX filter on combo matrix lanes that have never been programmed or
> tested that way.
> 
> Supporting Port A cleanly in phy-k3-common would require extending the
> group model to handle multiple independent MMIO regions and opting lanes
> into the power/exit register writes, which adds unnecessary risk to the
> existing combo driver. Keeping the ops local to phy-k3-usb3.c while
> sharing k3_usb3phy_init_port() avoids disturbing Ports B–D.
> 
> -- 
> Best regards,
> Iker Pedrosa

Good. So let's keep this thing in type C PHY only.

Regards,
Inochi
