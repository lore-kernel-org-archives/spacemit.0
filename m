Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010675;
	b=M+vHeOdLiMGTNA62LFbls77mTiwPRL3LK0SUhvgWVuC/D9MExYrrgxhh9qHapKMJ2NwZ
	 7ya7IzCpKJyfxyuClXj4TpI0La45UI2WaaFfmFItRl9VXt/WJMEkR7od76m8cPqygUl4+
	 gpcTp9Qttd8u5BuiSfk/1l801KK7zvAmi2IF5vJ/ZRTaEqZIdjZNd1Iy30Cdrn2xEiC4H
	 vNn+AlbEl1WXnt4Rzlb17Y7Qk4HdHLgDiJlAwW5QTpSvGNviLo/TNLveuBNJ5YIeEWzWI
	 EbLLTM+R8KNkgwi7Bm/tav9Ba3zMkWjAjGp7Nh/31kl5kW5BP9kR82bY875pz3SjatA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
	b=OiT+8tmgPiq+L0AG0RlSzIzAzXtBJ8yCMBGufINuaGEI+gL/HGqFp6HK9swOQZh5QVQN
	 GJh/J97ahAsXTPtcWSMqxuvK1rZ1AnVTJAJ8xQWF9M5MkeXVDAQHfqGLBrB0tvllr4hDV
	 BQO0r8GlRKiUYScHBiYXdvLt2WxmnIeOvabtpPeUB9gGSf5/1p5xlfExSNnfhZYnKvWUC
	 LpIyHRNrPg0JCwoQyltMZvri5fruXDLPoPcCHliQDQ3kjS0qnCTvav27FY3H6xcdWrfNK
	 ChnriTuGE12b8F4RJhAUjeAAqlRBaliXAVx7tl8n3x0Gjn+hAndxMtoZNzlyzoxWG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UVF7DyLu;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52893606A325
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 17:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52893606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UVF7DyLu
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so487613a91.1
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 09:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797010674; x=1797615474; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=UVF7DyLu9ra0WNs9ZuPaX3h1Ut9VgFeqHLSBgOEnpfJy02vrsbPlDTAHPwSmBTeoIp
         zJGrzS36sTSybHAcvPjbQlHFfSWT6zbuImilcOvGBrs6B71RwFQ+SRyM6F1Jth3hAcTS
         RtjL/sDKYfQg1DQq5f7ozLX9vVGeor/zlGANZ/VBtOEDlizc6iJFH3btrs5vqo/4wD5b
         VhQ4+0ewTsALCNEnym6zt3SlIiBT9cDdekulTpHy0VIA8FTFpyR4WT5NVA9xzbLZ5SI8
         LkyYq/12bToHByPMdJAEE2tsNKXaiRD8uvoIV3+D6FK2MVHlEmXR+4d9ab+/kGkoYG0d
         Q1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010674; x=1797615474;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=BOeB1FiLIduhJ0hev+69lFQILQuuuuvxddMy+WA+Qt3YUZB4INDt1f02am26/pUBvi
         ZcBUjjX/FQYdm/TGUhV6JcaA7MECgJ80Rxi0dt4pUwsdquNNaskKQUlUUAk5hGZ7z3fE
         z9HVCQpGSuxDbuK7Iu3XWv0SHsog6WdReZCmwqSIf3zwAAJGMjxEYt5kylCF4VYO3Fq0
         dbhxaPDLZH4OiBH/Dc21B6pPl+QK8bJKEp9PXiifUgjDGJBS7PBwvEyxpo97ZOoe34lF
         0sJhmjJmsOQLTrq6Xdz1LYIM64JrJNpMDmCfO7cLQQTMxPcQNEN3D0ekkpjf01sk3xEI
         wnpw==
X-Forwarded-Encrypted: i=1; AL+hErF89yrOu+KjF6XEB29TxSXFqMATIgMYFT7quf2797UYGFfvRY8XqFE3kr0l9uYsb+Ldg8i2WT/q5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEf8wEwTLNd2hPHdWOTFe/cm0nck4o638+JrPD8yr97F07fvxgH
	fv6iGPzM4ldpsPTe4ZOrbrYJ6ZqID/Bms3mo+LhMsJFYO8a5SzNyAnfw0KbH1DypFWg=
X-Gm-Gg: AZFdTZdFAmRvUucdw7/kozKDppCSFwjo013lL6uDPFKj4NfEkNPl6sMSQyUmP85YB00
	41fCFlebL+wfKsVKQHQioj7qWcOd50OpkuI7P9PD1dkHKOX9RQVuS1vjT8isRg9yr0HgTCOhH+r
	z0BgBMbkHuxSB8sGM07k9/PJ+pFtTVgRQu1KzknBIhDqAqLWw8cblqwRCuXtlZLhUQA1IhUp1vg
	N0xpuRZBLfOQCZQ+ulgmWvY9CbCSld/UWc0AQEy6mtW4Nsw7713b7Zg4Ri8OLZuCstvgkVb7R3a
	+pnqz0eVv12CyXALYcJciuXY2U+w+jA1HbHK7/GpqnIZk1IawFn580mPOi+KA1eQq29tU3ixEXG
	nPquMdHk+IagYJNu+4xVd/dELHV6GQbPUkDBekvAtJVnYR+8qcKXnhwu+E58tqnFWUlROv6RjRL
	CLys5cryttlPO0mhG3OnSGq7MYqhx5Mwxt1y4N2xJjgHiGRV5955lz3qLDH6DcTN9yRo1zGbs8G
	V7kmb17GVvjlRk2poK3F7l2lb8k1UwxCph+KxlpoYb89rNlwfG4ra1SqAHQOkY8j08hPg78eWwP
	1REOysayIlmKPNya6kFwF+iBI2ieoaBdMxOI9WjQtCEtaAE=
X-Received: by 2002:a17:90b:4fce:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8ba6e274dmr2479637a91.22.1797010673630;
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf5542b7sm4625166a91.17.2026.12.11.09.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Jiayu Du <duge1256@gmail.com>,
	srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 09:37:52 -0800
Message-ID: <7h7bhfn2fj.fsf@baylibre.com>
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

On Sun, 29 Nov 2026, Jiayu Du <duge1256@gmail.com> wrote:
> This series adds read-only NVMEM access to bank 0 and bank 7 of the
> SpacemiT K3 eFuse controller. These banks contain temperature calibration
> parameters and other configuration data.

Tested on a K3 Pico-ITX on top of riscv for-next (v7.4-rc4-26).  Unlike
Iker's early unit, both banks on this board have data (16 nonzero bytes),
the other banks read back as zeroes, and the contents are identical across
re-reads and an unbind/rebind.  

Tested-by: Kevin Hilman <khilman@baylibre.com> # K3 Pico-ITX

Kevin
