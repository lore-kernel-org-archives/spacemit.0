Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440500;
	b=bxyNxzAjfrueA2DEK7gmY+nFY9sCp3q6KdBUKJRW+3nZNLNcBzIOcvVHC0QAV2JTn6jd
	 KaHSgusbDyrcHXQFOycFLNqFtdPH5dQyElVi9ZkChoEtIsxbJBuxevre/qqksyO6klrDB
	 KIFCsilqpH3+KO2/tyW5seBJM3YlsJ/AMqSvE1SSZBb/qqPhf1qtTBMTgPAdObfiWAhzo
	 dzS4IMO8tzLVHeXX0bWfhLDFktF5PnR3YANVFfKogSDfGKSMfl1lLdnsXEGN+PrEcHl3T
	 k6FPMBKvVTytoUXKH0FQ5T3kUObt97ZJ6JQUWdVh3zsXwQWQN5BdmJT5KlgqhoG15CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
	b=piUsbJ1XjB4zfCdmKg0yFbG/yHTdno+PeYUCwjMqHvhUrYKpHeEd1entHTogqDs+po7T
	 Q/TbUNSvv9KBqD5XFyQxq+l92H6vSz5qxnnjw87mXxJzCobaxH3gqDDLpbMO1QZIHMzJn
	 m9k3Q9HvGCeOk5NgSEl9DONP3yG1LOGz9QPJ0HtAFWieNE09GjX/d22ykI68H75PMWkbE
	 ttf/wjpH+brkf8q+yCxDSAQ1mHr8t5zgqaR8S7etC7/nKJRmg7WBYosUZ7W7iqB5zVD45
	 2j610Rko/Yb6Ilfcq6LfDT1kQKirskEX+ev/xs03X/ylX6QfglEFOepx8WEdbBAlaQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fACTOmc1;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59E4606A333
	for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 17:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59E4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fACTOmc1
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1321305a12.0
        for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440499; x=1798045299; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=fACTOmc1ZwuPfcBuw/1mTg/NoG5iNICLlfSnEX7DoKqOaxRbiMK4GxAob+tkOPXH94
         fvrz/wku5c3g1TrceiQ1fiaf/BaqIOz1sQr7makBw2+l4RC4FSPXhBF7lA8cbsw3EsaE
         gFUQRKZM/s+sj/LWH/aGO3Nk7EwOq9g01I1xkHkzbSZ4pexSFSKMzD5VX7UDXDndQ1qZ
         P7bzVe8Hris6a10CqnONmEacv98OTjVY8KSMBVqhSlg6HY/a8uI90LlV3ElMoAktMJoq
         D+ZjoW/gmJfvNzlvzZwoAL67lUgQbjra/xNCcTC8dNQh8+vseb6mHIIuJFkHMpP4NNCa
         GowA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440499; x=1798045299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=0wDbrmZhjk6UpnzpKAJCrDF1LtcRZO2dV51WFZP1szEx/38oDWDTlmif5Cy9Ba19WI
         f3JSUN6HWrXvwTREs84HcbUfwolushbbXvCGQH9hW6kw+NfaBlJ8A5ywWOy+M0nBiCL9
         JbCSd3M+OibC2ruLWkZeB8SkGvuOdEfyYRfYdOEsxAtzBUW0uqdIG1dT3nUxqZMgLrsu
         OJGnrrrCvzwf/1AWwfREe1kFFe6oSebXMDXGvOeN6KGtFwy1BDnaVz7zlmQy5bCICbn6
         xus7DP3C25y7kOFW/rJUKKDoYNJO+Lfq15+lCnwyUPj2V9ypdUAGw2l75DEi2EgT5JVy
         Eyqw==
X-Forwarded-Encrypted: i=1; AL+hErFOSf4eBakzBDuO4fd6LEprBl4LffSgjYR7oc7ESXqgJY8eI/rckVRmBvhqeAvbW9F2NkaP5X1VIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGyG6r+f9/+0TvFt0OM4vJ+QcO+XaAALY95YOthcU/HPi9l5kJE
	2jaEL4B2HE8+Eba7IbZuZTaC5EyS+5T6p0rXEpM+JpMtDB1EsJNBtvT6
X-Gm-Gg: AZFdTZepx0p6aQxUTjlJrFA0QChIO7RQKYUU49rvBT+EXKmuvt5s+obsW28f8DRrI11
	wbiUNUWHIXP/jRoQl/oZYekO4CI+SXaKbyoT5kX0sboy7yRHjkU0P6QV80sfeATshjrjGBes7Hm
	acHObRiL//mIpku3azgvca7YLeYXfzWIsFOGyweU5U+bfo1O3UxFlwn0W1e+Uqz8Pf7wxVi3Cqb
	BhKk6Or0KQsylyVMdQYB+JnitMU5XWp2QiHa7xQwxDrQy8QLsutFhVrDDtsbA4pGrA0G5yHoxr7
	Rxh3jIxYVTRVjsJPQZ8bSTqYiA0IkqF6/r4WdbF8IeIQ+dC3n2BpG84jK3IdBoV2g52Q3PixaiY
	zNS1hzFzFWkTrpTE0xeW4LiT1S4IoP4jSQ20c23zcads3Ju3QBqpSeKbn1Fsmyzht8vR265Kvk4
	EKwcDBkN57JsYP2ADd6SatKDDCaXyV7G5VVaCFj4Wo5QVdWGhuEfPGJlkK3n1n7fAuSGuMjYeTZ
	BB2f4Xqr4JYFf5Djj3FvRC7/cJkCdSY0v3GxJLTp3f20Vg2O1V8lmXU7IUnk+yXWeeXiYdV8EG/
	Z0/a74f4KyymD/FTWg5FpNo15wa1uk7qeBXFdPU9Z5SZCYE=
X-Received: by 2002:a17:90b:2252:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b94c958c4cmr2430184a91.15.1797440497489;
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm11263364a91.14.2026.12.16.09.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:01:17 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, me@ziyao.cc, 
	linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, 
	dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, 
	conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, 
	linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, 
	troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3
 temperature sensor
Message-ID: <7ingpfz6ervv3feiyuegkvnnsshkc6ralcmsnhll26nxgxvutn@cjirstucn4re>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
 <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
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
In-Reply-To: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:50:08PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - interrupts
> > +  - resets
> > +  - nvmem-cells
> > +  - nvmem-cell-names
> > +  - "#thermal-sensor-cells"
> 
> There is a bit of a mismatch across the series regarding interrupt
> handling: the binding marks "interrupts" as required and the dtsi wires
> up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
> text explicitly notes that threshold interrupts are not supported.
> 
> Could you clarify the intended approach here? If hardware threshold
> interrupts are only planned for the future (or not going to be used),
> "interrupts" should probably be dropped from the required list or left
> as an optional property if the hardware line is genuinely present and
> you want to describe the hardware completely in the DT.

This series uses polling only, so the driver doesn't request an IRQ.
The DT binding guidelines recommend describing the interrupt even
in that case [1].

Since TSEN is wired to APLIC input 61 on K3 [2], I'd prefer to keep
"interrupts" required for this compatible.

[1] https://docs.kernel.org/devicetree/bindings/writing-bindings.html#overall-design
[2] https://github.com/spacemit-com/docs-chip/blob/3ea42a6af47f2595428e2870122829dc5e8fc856/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md#L82

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
