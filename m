Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016766;
	b=D/L1DW/jAwZmajcLOncO785Q0LCXxS5UzUXQhokueNLpPsvzik1hzeG2nI+EqEAxM/WG
	 JB4HvIKOY7ct6pTWYzQBld5tLuQkuFyfJgIoNtVC59df3eiJ887t9dyvySJmnnpi8gZFY
	 FSPcr1q7wO+U2K5KjZmWvBfPhb8t20VwYgg31rYryEKDaLZwjAh4sqGrXFXtj7igY3Xpr
	 Ars3jQLepWakanU06A0QaEhfqmMqnqFkSC63z5hy91gpbMCxtJrACvFEaZpplSk7pX9OD
	 gcEOGS/NXckhJudpMX+71JCIrz2LhONOxQOokvny1wBaWfw4dNufn97NPjCGgykSS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=FczKBnqTd3dM22koIANEEYm+CEcfNk2R4mOnVGGH0AQ=;
	b=ohpAD1RyTZRIrHsKgtEHZ4zA5foDUTQ/j7U7F8nFY3/xS9MWSKU+2QV5fld3Tkj/JAen
	 ZLu9QlfK14MeGFeKAX2GnOS6VUb6VaD2P08HoNomDYzAUeeDwSx+gRSa+0ju93OVhOEag
	 4INybfj5fNWxKWSK/fTEtLc8KOZPtt5qrItuJF7M2IJoxj4PGg2lnn2uWlHpw0odnZhSQ
	 nN9/sku+F6naIdgZlywi3Uarcddf5aUSazGih4VMA4kQBHHiAfprrU8OQnNPZV3Gdbv14
	 aiUSioxiVEFPv35a86B5kdxTFIhE+CG+W9OkY2ueI+TnhzCcco/dEcb8cn8qIWHvmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eBtU4Rib;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7BF606A327
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 19:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eBtU4Rib
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e647b688a3so569007b3a.0
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 11:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016765; x=1797621565; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FczKBnqTd3dM22koIANEEYm+CEcfNk2R4mOnVGGH0AQ=;
        b=eBtU4RibH2xaDAiqmiyJiKU/bp38VweCnfSMeNH7BeleiG+Q84QXPAOvVv97LGsRyc
         Y8Ic3rBwwhKqVpe5ybFbQNrrR+T2Y8Ojeyi9tvSWp6Z39W1FBXb5R4DowPVIxCNZ3sui
         ODG/xIBoYPrnLBo81/5bZCcdq6Ako5Ma7+n78iT/5WE85qV4BVIda4L+F3LfzHrWzZ3X
         DWmMldvygcEX9jjouZxTjbS1kEnmAZxs9oCeLlQSojy6LMkoud6GY7fBC189Dcu1x8u7
         TBo+mhsLt24CZ6dDxfpJ4Ee4nC7yMmO97piYezzswk2lumhwMq4B6js4xHppDJ8Se0Ar
         2wzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016765; x=1797621565;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FczKBnqTd3dM22koIANEEYm+CEcfNk2R4mOnVGGH0AQ=;
        b=JCtod/qKpMih4rfKzdlslhb4rrYgw8FxyyaAmllLgdOXcbZMQyK7ZYid/lMKIdW3J3
         dnCFG9qdJgFBcvZM70Hez8beBKm6oLtbwHJdAx6KnYhn5SUL4DCy8D4psf1dMFz2ZNNp
         wsA4EzMh1ZMNM9xHOw+AFs0baESjSMmMmOoqxWcFgNX80j48geboCu/uoghCowDC9D7t
         JMxHp9YzRsU/5zm5SPnqZVjv3zU25SNeQBVjHGLxJ+vc9w66eP4ZuuvxxddAK7aZmSOI
         eZVEVV89yFEuC80WqgEhETUac16itK6xVZeZHPJtOwnoxFLtSrURDD3O+HPOfpAq7roS
         HjQw==
X-Forwarded-Encrypted: i=1; AL+hErFWJV1PdsbMkx5Kcvxhd9Dz1kOlVHA1A/jjySq5DQ9GJWM5DxfuwiaANBU2MsIN3iJylNmosyZTng==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvKscuW3L4kqYlAJx6pS2wo1YnFk5c4jLr8g9Xz09uMNA961Cq
	yBhjrXLXh0VcmzWPKMRw+DwqdIJit0RA4KWiYiA3e3fY/72JDeim83EAYIQXmrKx5Lk=
X-Gm-Gg: AZFdTZf/0Tnu0LQX2IrCPgEq7a+tSkiBFXdBcIPyNn4HpL8rOMoklEINr8s2Xkr17gj
	wfjUYr4PO1BNmlweA6oqpPMsYgCHhtQoGuoHx+8GRxVRcSBqK/OkskprvJpBbtI19lj3AfzX5tj
	3wGjGqlPQMMJko1DhUhQ69fXxuuxbmmAGzY7qj+8ynmj7CSRPyTgw3qijka20Qsk0dEeXqCfnyC
	LDYrnE4r7vqiKVc361k9SXyXGH9ceYNee4/eNFm/u5uTXym1Wci5tQ+gkXlqfOXib+z03Ixsk0Y
	OsHMLw/XwU/hUj1qy9sMLDOp+05uPR+1facsBhwuaPPf/N8HUBDvlYv3iiWn6EZR4uL1tLoEZz8
	ac/0NZGM7rEINaGbSqHl9FAuhjsMdUwLdnJE5m/E0BqpdufNQ8DuD8Jghr6srnh/PQ8TACaUUSB
	thvmdm+S63mQj7aoVLaRXsdVEcCTYgAtB3Bex5D7QIGXliE5lEdRe6fPvnilJpNQ/HPxua7P2Dd
	yGNMf1fwkRjBRLe34upl01ROsbFQz8a2mDE7ydC+oJLeFYZ+6BCMEHf9B0ctX9FxDojbVH91jNR
	0qc7bZTQNuxawTYsutHwQg3oW97winsohFH6TIK/3Gp/nhajiYPmrSAOFh35SK8EaCgD
X-Received: by 2002:a17:90b:1f8e:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3b8c2f2749dmr1536755a91.15.1797016764914;
        Fri, 11 Dec 2026 11:19:24 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4931293a91.7.2026.12.11.11.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:19:24 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Peixin Xie <peixin.xie@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	Palmer Dabbelt <palmerdabbelt@google.com>,
	Peixin Xie <peixin.xie@linux.spacemit.com>,
	Troy Mitchell <troy@kernel.org>
Subject: Re: [PATCH 0/2] riscv: fix virt_addr_valid() linear mapping check
In-Reply-To: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
References: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 11:19:24 -0800
Message-ID: <7h5wwzmxqb.fsf@baylibre.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, 02 Dec 2026, Peixin Xie <peixin.xie@linux.spacemit.com> wrote:
> virt_addr_valid() on RISC-V currently only checks `_addr >= PAGE_OFFSET`,
> missing the upper bound of the linear mapping on 64-bit kernels.
>
> Switch virt_addr_valid() to use is_linear_mapping(), and first fix an
> overflow in is_linear_mapping() when CONFIG_MMU is disabled.

Tested on top of riscv for-next (v7.4-rc4-26-gcdd490c34b76),
built with LLVM 22 (defconfig), booting to a
Yocto (meta-riscv) initramfs on:

  - StarFive VisionFive 2 v1.2A
  - SpacemiT MusePi Pro
  - SpacemiT K3 Pico-ITX
  - SiFive HiFive Unleashed A00

Tested-by: Kevin Hilman <khilman@baylibre.com>
