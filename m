Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387939;
	b=N0H8wBchVLVz/FqK+uRP96NuBknlT6GcNph/uL/FwLiAeu1hDfcPYlgLCRwq9g6G0Cxu
	 qI1gmN2tgi6IXUtatp72nOKecq3pXVAzVGGb+0vFBQml7Vz7uxk5dcyEj9yWzjIIK6nG6
	 IGn6ku5UV4LvlCXlDp20J2dKwV44nDxz8zXWcD7L9pvXCZN78et3KdALNtGNo9JrprpRa
	 NOISKtyn8xA+f7bByY2c2edHNqFfMowVCnwjtF6fhmWa60P3Xuu1fUBl55k0EWleQTJZW
	 8MXGR6FMrvvI7ykR4+EpZmaqbF1M0ySczCbnhvQYUReD4pbk2Vh0Wqse6ouN2G59rqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
	b=tGZQ2rY7MDDmKWMACrpzD+X7/5B2qlMhjeG07GtkJP3FP1tlOeQsjY5XKKQW7+u3tcc7
	 Q3IB8hnUy6wb4R42mrg5icg7CqEuET4PfSJ2Jvt0adsHZ/mummAEydKc1US+pH95R2UhC
	 raigCI6apsbrjM9qSoQqlnHuLvE1sqluWWDiuxOs6Sx9Q+PVwSYAwMZpgd9TXDKRorXqL
	 qzQikY8wark0r0a+omk56HfMe5k69vB/GiW0EJfgrZKGK9j6xOJxq2TblUOMOKw0ErIGR
	 A0qR3zqt6OMFJVsToKUU0Z5I8GIQqQn2v2mF+4LR21eLECMiIJIZ3+S309MFcOd64bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+YvV4Xc;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489E6606A32F
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+YvV4Xc
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso361862b3a.2
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387938; x=1796992738; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=w+YvV4Xc2Asi362guoHxpMQYMGESRg0vBl51hRaPYh27ZJ+bQ6Zs1LP9RXfroYnl9V
         HBRwdb9INDibRwDowI7V7d6BGLVy0GwrFpzM99oUY4PcWWfBwXkoGiwUlDTyRDGjUwfw
         OcPOoQpVZByv64ddaCfi7PVCZHrif6y5A4flwAeViTzjZktdWrI2gbf2CrryNOtp3tfO
         xwAhANqNvu5lufdoxjvTFKm9OpxliUKYeJHGSDtnk4LsI/vQCogeMgyBkkz+SLFotuYy
         tLG//SgWwTuZ4AKxNuChhC61A+c7ENZNISQxVUAgmAMrnrAt1M5se4dxlH9s9t9Xb6yB
         ur9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387938; x=1796992738;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=DrJzLRMYxe8+Lq5CmnWqiCSh21UQ5SIW0IXzPZPC3fxc8cnNnGT4rLk1XZLqmJb/XB
         Cly242iX/1k0eBn6WxnrEmQgIJNenqBLipoFb+NUw66P9nbISALKjKrsF26XaGbNN1FV
         WZhqeS+oJwBdbxgRRMWZr59wzCfI3BCHTPmtogKIXD/delHoOa8DdiQ6nz5NFS0+uL+i
         7eXM++C4DR07xc2NkfiJMZjkw106qjmyUCanU/VqrXQMNhn9mLMxLKViERYuRHj+sk/Z
         SU8rVCUemGvcvQUg540QiRiWEDbQyYBpu2Czo/0f15xesQelA9Gr0H/7ITpDTVaG1BMK
         r7lw==
X-Forwarded-Encrypted: i=1; AL+hErF2T9OaWUIXEiM5zeE4W1Y7fmkFOupMnWh3NuCCPtErEfEI7rOc+JaryFP4/0cvMIYdchYN6vjvyQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF85iWz/jI2BK47MTGGvsNZJ8yg+QPIGuhxsy+loF6SWwE0VAnQ
	eogAEZ7yD7EhVy2HhXH0hYzihOH0YOR47+sNV5BoGiD5+QOOfjTOUvVh
X-Gm-Gg: AZFdTZf/TzP1YY2KouDrVT7FV/CGSrMUXeNZak/Fi/xkHFrUMtGpFWv7ZCERjGv5ZyQ
	6APHexOUEJCV7xPQ5GQi7U1ppQuJPNKuG/Vn+8gYYZie9aaQbtqpnn6y4h5pNs5+gdV22DLVNQ5
	/YgfZgSonRJ7AtG8uJ0ErqG3EeWZq0PXH0xJ6Fu/++3BZw7IVmcWruB+vn7CajsIwkVMiPoEy/f
	LeAHFoJ18nRxextzqfy7wXccieA9GponFdOGDWsnQWnTjSy9CVtGMLH4y6KKGC6VDTjh++4swjq
	ePcNYJTusXTtI4Uh8Tpyi4OSYx2Il3W30YGtS0JzfPFUZLnobSkJdop9uYcWyI2Z6TjNHT8lHFI
	/OOoTSAiW0KofFf4s4KibL70rqNQFbb0J07VsCp+r1TRjEN33PQBXpZPnQO1L/GKjIKOiEMh9M2
	2bjjXRNyOGIb5dHIqg5v5nrRv5saAf0BzliB2g2p5Jy6E8onU+T4f0/96QxiaBHlcxVNOyGItvx
	gY4iNnYu105YImKLeYlTaZaQqJ4/+JInCKMKhAiJO68gMlEmNDaU0oYGV1pIICaaS3C4COuQUSi
	nUBlA7MHtfmr4R8mQo84hTAl
X-Received: by 2002:a17:90b:2749:b0:3b4:c66d:262e with SMTP id 98e67ed59e1d1-3b5e06723a4mr1343302a91.64.1796387938510;
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9183919a91.16.2026.12.04.04.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Date: Fri, 4 Dec 2026 20:38:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc, 
	aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, p.zabel@pengutronix.de, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Message-ID: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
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
In-Reply-To: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>

Hi Iker,

On Fri, Dec 04, 2026 at 12:57:02PM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 11/29/26 15:42, Jiayu Du wrote:
> > Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> > across repeated reads and five unbind/rebind cycles. Reads from the other
> > banks returned zeros. With the separate K3 thermal series applied, all
> > seven temperature channels resumed reporting after each rebind.
> 
> I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
> the SoC thermal sensor support. Your cover letter mentions testing
> against "the separate K3 thermal series". I checked the archive, but didn't
> find it, so I wanted to ask if it is going to be posted upstream soon?
> 
> If there is a public branch or an earlier posting I missed, I'd be happy
> to test it on the K3 Pico-ITX alongside this series and provide a
> Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
> driver yet, I'd like to pick it up and coordinate so we don't duplicate
> work.

Thanks for offering to test this on the Pico-ITX!

I'm working on K3 thermal support, but haven't posted the
series yet. I've tested all seven temperature channels and
unbind/rebind on a COM260 Kit.

The downstream driver is at [1]. I've asked SpacemiT about the CFG
bits 25/26 sequence at [2] and am waiting for their reply.

In the meantime, I'd be happy to send the current patches as an RFC,
with that open question noted, so you can test them alongside the
eFuse series. It would be great to work on this together.

[1] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Best regards,
Jiayu Du
