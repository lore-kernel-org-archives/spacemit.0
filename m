Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632202;
	b=YpsXeEFdtHu3m/jdB5F7zWfzNxMSXb78JgsZ3FxlfXZ3y4nsrHLoKlHOCl/a+e6gHYL1
	 +tLZFBQGz8Lkzf7zsFeEmdFUm9q3M/6FHvfhGZfyhEnPFg4VrRw3tbRM6zPCfQhPq0Lgq
	 3vVo3PsPSNSIpVKa8ovRreXodaz4XITb7Jl5YE1/D75qowigawMq8r33099v75REVDfHw
	 hmNCiYbGwuLuKw0q/KvS//JwnNv9xU5y2UfrbdkPBDzF8hl6qLxm8HV5mGoTn0cQmedK3
	 v47w7gxwYr6j3lOWScfM7SsaDPdwDk8k8caVcYcbKZrkTxf8jyEhSframgaFmkmkywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
	b=Ak217168+L96+Gl8z8XMJqrQx2TaQAhBdU1h+G2sJjPNhy9RxICSMSsFF0zxEPmw1OIW
	 TekuzjjwM6XYkNMBlhu9nKC59bOAvfOnZjEUnlD0G6noOLPyY5cxlR5CbXMWAw+fTRvpC
	 a+xdIj/5KxLipTnm+u6y9ryfpgRSOxVzT8Cv4VrQFNrJYVmI7HwPfBUXfF1lhUkDLzzz/
	 Hd2o81PZ26JGG0JBUp/NSYnKTuIqQmZzllamOkFgWvXcTYKsczOY54wN9XxqciJ9DYiem
	 dxaODnwxpwm5f5kRe8al0VHO8PRQP/ffpvJ2yo2sKa+JrTJv6KH0YZIGyrlRaxn0big==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0T8V60lW;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5EE606A682
	for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 12:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5EE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0T8V60lW
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so2944391a91.0
        for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632202; x=1799237002; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=0T8V60lWD17v6lYzc6B+zGPhmg/DBPEXUl+VZIhTHc6EV50hLVEZUXnrhSB1oWEVR3
         OY46xtoYyMxBI1dxc4K1WEd7mix2lFMgRD8159KFjL3gGL99pDCgOXwl4d/Fdn1mgYy0
         8ZmQ45Gn6Od+vK9pdShEcL0cFsy8pWYIzGck5PsCddP+bl2hZ/E2ngk10vTsPucCPQs3
         7JNtS0ZEMeBssaCtJ7azFZpHldaec79t2ClXkdZvEsbK6PVo31Zty6BZBawRhZwAYoyC
         sz/H+mXXP7Hh80sVXHFQDP1voyZeCAZ7buDaZMx7MoYikeTE7dKirhs4ycPbj4rG9OA4
         yD5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632202; x=1799237002;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=jA2ItPx05JQcE6L8bMv5io2YxrqCQHuwMYtX6zV3aRSOhLz/ALOwSq810hw+2l1Z3O
         Ne36P1wWdxdLerhTVxbrcPaoIII6n/zOEjylsN5kFjHPuYLbPviVw5Z/BCDToe2PWLIv
         juOa2wGNsKFxq/xLgVjlPvazvHUdx4tYn6dlpnasSCS1ZA2WCIZ4kFGADTFZOiQmhp7k
         cMZ3rIOHWQClcEaleqGv7V6DyL4h3K32crUQX2pJHKAljKy2uMH3tMzEWnlh6fXUl/JZ
         5sJ2xxxfmiD+ejH6oHBjjqYP68Dqx4tolHnsehJAtoMnhPuW/lzC526DFSrMvmYZ92Pd
         hWjA==
X-Forwarded-Encrypted: i=1; AL+hErEFIi0764HMmzZe3sy+eXxZnwtcFUAWMr6RVk3zRrn+zT+RroydRdUw1/Uv1AmluWwbk2aAvzk0Eg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0wpMQbmmNYjbsnPBRCddELUjur064lR9zNaTREC+ANQSv9+Ed
	dNgt8ed51ujRxjTq/yXnKnv2dEcHor3L/d7hTiIKMZKIKR/mT7zvS8b9
X-Gm-Gg: AZFdTZf9IjMGj1hngyfrJeqoNarsRlW/CWHbjIJNeoBxxvMRBEO/SbPdCK6N9gWK9jl
	S9Qeeo8lo+v9MprSAoKh7a4kUECRm3z+tsIaTC8MPGBt3HRcVvm30hAJPfFsavuE6WdKZhjDJnl
	jMiydztz7VnOYzV5eSa4O/VJvInivPykn8NMGuv1IGuYMh+mVovbY9lOXUr9qT6xHEQ+XEHAtqI
	8kyZGBKwP5iAoSYkMpbenivRK2Y7hfcFODxbTPMDosJbGWF/3ke5G1jOA7CoAQ9fzfg71DqUug6
	SMBr1hqhJY0i8ZklPO+CeqrToow9sG6SLddi4+81PDAmMg3hgsos2ISc+BqYnzMjV9JiCcQVREL
	Iq1jTU9IluOJEUNo5ZcqIXl+XNNW+VpBatBebUkc14hMS1swMuphu2gTRy4xI8QiNgp895JNUhr
	oJ+qbR5eX0itV8uiGrF4AQoUNtv3lFUf9nosdd9JxNjGrzO6FsAf4FxR8beEfJ4BzUNL12iNFZ0
	BuHQkzdoZPha5jmOli40zEWtkdtjgOHbEPYpt592WlmW3Zxbb69iWNX+Ox/bLS/obZQpo8LquWl
	gQqU9FhGBJwC2TgMIQb+qFhku3203rfZ8y5QHenI3UhsYZyq8g==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr17049803a91.42.1798632201681;
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm12038823a91.3.2026.12.30.04.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Date: Wed, 30 Dec 2026 20:02:44 +0800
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
Message-ID: <azTyEARkeDs4jrC9@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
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
In-Reply-To: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>

On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
> On 28/12/26 23:17, Inochi Amaoto wrote:
> >> +static const struct phy_ops k3_usb3_porta_phy_ops = {
> >> +	.init		= k3_usb3_phy_init,
> >> +	.exit		= k3_usb3_phy_exit,
> >> +	.power_on	= k3_usb3_phy_power_on,
> >> +	.power_off	= k3_usb3_phy_power_off,
> >> +	.owner		= THIS_MODULE,
> >> +};
> >> +
> > 
> > Shall we use k3_pcie_phy_ops in phy-k3-common.c?
> > 
> > IIRC the type C phy and the normal phy share the same backend
> 
> Hi Inochi,
> 
> The backend register init sequence is indeed shared—this driver calls
> k3_usb3phy_init_port() on both register copies.
> 
> The phy_ops themselves cannot be reused directly, though. The common ops
> operate on a lane group (one mapped base with lane offsets inside the same
> region), whereas Port A has two independent register regions (two reg
> entries 0x10000 apart, 0x200 long each). 

IIRC, I have left the room for initing the type-C phy by registering
two groups. Is that possible for you?

> Additionally, the common ops only
> implement .init, while Port A also needs .exit and .power_on/.power_off
> to manage the power-down override and the LFPS RX filter via registers
> the combo driver never touches.
> 
> Because of that, the driver keeps its own ops wrapping the shared init
> sequence.
> 

Good, this is fine for me. According to my knowledge, the combo phy and
the type-C phy share the base things, maybe you code can go directly to
the common ops? So the common thing can also have this feature control.

Regards,
Inochi
