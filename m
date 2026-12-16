Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440381;
	b=tDL7Und8wdz0disMeFvb/RXPwKTDmw1IPkKunDqlMrxHlI12e0FBvjOONzzapXsWGCOo
	 2SzOd+ze1lbJYeQhIqQXbn5vHAaug3X6yqhyxHCdJIDQ7dJ+d3Gv4J0NYScXJEqzpI1Q2
	 9GoT/OZEy4k3pE5kDg4j5H9Bhb+MivJMnGJObP6BaNUB3cVx81rIpQRTAcdDJso8MKoBi
	 8xb6XgzYM46EmG+S3TuBeDv/4wCyz8RX7tNC31LFzYizuE7xJRbWQ8XL6YOm33fyeIjmQ
	 7uoDDFwq0cDdP3zjCi65hFCJ1VKidDFZ7SFFGmpnLjLHprIynJsS6z70mGYL2R8ne2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
	b=u6JpWkOqg+NECEllmi+K3+O0B+79k97kmoK9pas/Ez/9UyaWyYawXpHgZJsQrTdTRd43
	 /54fZilGSVW5O21atmzy8+l3EBTmKUOKKzixgkI348zp5bhhnEOjo7UUPGhrCInD66xBi
	 po9kkFFxhSLMmQ6cDJcUy0SxDjd3Y7IIyFaM4TVOJdqGmvY37DD0FJieav4snQ9wMrKdV
	 fprgHePZKfs3JPXiLRbxWzXOGO2pW58itBWk/NysRDHK7bdcOMMz11UjTLXI3exfLO16V
	 EqAw4fKfjv6aC7NlXNbxXRrEifrpsRLd2MJ6Y9ZyQXoHlj4EpxdK3WtZPpGG6DptkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeRzGKNz;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D9A606A326
	for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 16:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D9A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeRzGKNz
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f156ce1844so272756b3a.1
        for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 08:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440380; x=1798045180; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=TeRzGKNzmAMdFCIqecmZNP2u5tuT6yMmcMN/0vowNxoMVYQEk3bm7lIAggZ3Vcy3Qs
         kImYcy7fFB04ALcbTT5ZxiHNg6bvk+OQf9vnCn/KdfPruwwM8IJnEmTBDNA451mBC2Fm
         M0rk7dLCY/IWkdLMegylCZltJZwwYusDvIOWrPq4cnEihZq26MNXLIKP9oPG4iPaJNJG
         jM5lP27zOrzSFcH64MANu6TG7M5+c9oOk1t0s6MofLVOQ9BOe27Wu4UGgEnBNLFzZtiY
         KmMDlgt2wMS88SKKIovOCHrCv9BNFcByYIxZDsrLsgsmpWUM+299aDoc6ctpywvg+Nfw
         nBlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440380; x=1798045180;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=TrkGraWBtmOm5sIsR0JYZIBuwxquTGsOFXcIsLuWRo8iuVJGKNRZdFBgq4NAmd1WN1
         jZyjT+uYkVzM8DcB0VFGn2++gCU1YDsRk4Hd6TdOb92sEu2UfJZzChJa49wu4gm5+7Kh
         rfou03dmFblf3kAidAuA/msP2H5ufe0IfXSI3oNgXRg4TylXf/SAS0kmuQyduo6riiJ/
         wwRiWDuh5lbGsFX3H6Lo1gIMoOVHp5otMflIA5yflYceGbCgIV8E5oA9mzeAEX3pzbBn
         mbtFLL9cXL+MSGmT5X5URsw9Ei47M5KNVvLNE9KgLRdm9OFve/gCr23q3iMgx92VUZW/
         Fxuw==
X-Forwarded-Encrypted: i=1; AL+hErFePLt0rG46D500RJexmoqUjE9/egE/UayHuKMUugkJMKIZ3qfJG1BgnnFKcPpnKRBJrxrQWfy0eQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0TpM42cLso/YyXXpRDRWF80NTiAIJO+GZPC9euGfWysrtbkh7
	5lkTph6EZoj1qqY7CvHaIGEhp56dVQvCZ59kzkeJXQBRkpNVgYdrTTKS
X-Gm-Gg: AZFdTZdEc1KfNKAVo1FNralu9pwxPc1jdUICxk6aLW4cGlzEgXlrIBysckQ9W4S9Zfm
	Tl//2i9hX/HQkPFuMIR9VfE3moF+pgNeOzTqSeWtQ9tgqxl03mmeKZUiJBSBOH3MApvD1iTK/5d
	B+KIhJpMQqY2BFkSGPC+5IcAGAymSSNO6OMpepNmZxUEAq67nDIBVsQWNJZuiVr+UC5Jz8rmvA6
	bfnPeCqYCsYBXYz120vhKR63AhAu1ZPT3vc+HvqjKSrW3wFQhkXJj1lfqs8vc+1uXDveMu69wqP
	29S0V8j2m1hjtjocY0G4coGk0e5YGMEUdRtaYjtLF1dTQzdaPWOYiVMU/+6+Mk5jHn+fJ797wf5
	02OuA4HoBZwYIV4NzbT7+8KOh1Bh1i5ueDIsY2YqXxNosA0FAEflPVFJ9gLvRP3dXikeY8mvn1p
	mNr3RpQh7S0ZVD9zGnZMc6K7m68w6UciXlkq/4CiwqCx2Y+vbunPn5rAeM9sjJnYfJ0nbqdE7Yb
	suoFR8D3cSAtK7DVRbzNxu4G+rAa/OHj8d0Na2fyEXbNNfQSi/pD+yF5UzB3R30vv537xXWL9Qk
	u76t666yJ04Nz2+nU/n3T8Eyehy+6i5p9PyHZSo+4f3fBdI=
X-Received: by 2002:a05:6a00:408f:b0:8e2:a5ee:b3bc with SMTP id d2e1a72fcca58-8f08c547ba1mr2780461b3a.19.1797440380039;
        Wed, 16 Dec 2026 08:59:40 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5984035b3a.19.2026.12.16.08.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:59:39 -0800 (PST)
Date: Thu, 17 Dec 2026 00:59:27 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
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
In-Reply-To: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:44:38PM +0100, Iker Pedrosa wrote:
> 
> Hi Jiayu,
> 
> I have tested this series on a SpacemiT K3 Pico-ITX board with the eFuse
> v4 series applied and can share the following observations:
> 
> - Both drivers probe cleanly. The eFuse banks holding the trim cells
> read back all-zero on this unit (which I have confirmed to be unfused),
> so the driver takes the default-calibration path and logs "Using default
> temperature calibration" as expected.
> - All seven zones appear through both the thermal and hwmon interfaces.
> - Idle temperatures sit at 34–38 °C across the seven channels. Under an
> 8-CPU stress load, all zones climb to 41–48 °C and decay back to
> baseline once the load stops. Repeated reads show no drift between channels.
> - Regarding the initialisation sequence: with CFG bits 25/26 left at
> their reset defaults, the sensors sample and track load properly on this
> board. That is one data point suggesting the downstream sequence is not
> strictly required for basic polling, though it says nothing about sensor
> accuracy on fused production units. I am also curious to hear what
> SpacemiT say about those bits, as understanding their purpose would help
> settle whether the sequence is needed.

Thanks for testing both series on the Pico-ITX! It's good to see all
seven channels track the load with the default calibration.

SpacemiT confirmed that setting CFG bit 25 enables auto-zero
calibration. With bit 26 clear, TSEN reports temperature. Setting
bit 26 selects an internal voltage for debugging.

On my COM260, bit 25 was already set and bit 26 was clear at probe.
For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
TSEN. There's no need to toggle them afterwards.

Would you mind repeating the load test when I post v1?

Best regards,
Jiayu Du

> 
> Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
> 
> -- 
> Best regards,
> Iker Pedrosa
