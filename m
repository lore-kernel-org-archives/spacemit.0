Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945593;
	b=4RrHXzz2ZejKHpBlcam1M7ZFeFxZ1KtwCVczrUyZpI2DCylTQROurchjRl/KVjyGJ2wI
	 Jyo7WO8eDzK6VonAWMWRrXVxuC/DAEUe8GxqwRf6Imut3gzQw3dPzZYupRR3IkgKFABxQ
	 VMpo+aIZ5v0Wv4IHJKSW8R/dfWW1xLNZfYV6RrYMsw74oiurGkUzeUnI5DV8BABUu7+Qw
	 /czNxiHwxYG6nlFpPlFoAQu8ZVdLPgU+SCWzSPxaAPxStt4OlX1oe5PNI+7rZGUfgtXS2
	 bw44oxGSmC9KKcuuRjtJyUxbOKR0CG9FeBKXtjAT95tlwvRlYEN3QoOfT4Ul0Y4ucVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
	b=HTMTkuc9rdS5zE5neL8S5GhpZqfpRaIWIGigxBAz7c8khyO5RIty6gkxrFh+sdHFWSQh
	 w1iqSzclSba8rF2bAuaKivDvEnBuZ1SCMTVdaXhY68KJdHf0D+AX+hRLuyJiZIo5sjkwa
	 re1/5YuccJezvd0zOG6tBrzqE+ygsMnWbDOx+P6G27DlgH0hhU8Dtvr58PvUair5/9Cis
	 Nb/FUlI1qL3s84aZRYLCSvF4k/3TRVOYtnzsN1ynOpWOlkncIbk2GTNZ3jVWGu/Ro7bt9
	 HDaB+38KjS85/m2f5Tl1s1Ty9QE4cV9s8zFQQi3Bgyg2HU5sYnGA35/jU/i7XcZJ9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RlRf0vjc;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75095606A680
	for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 23:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75095606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RlRf0vjc
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso395115ad.0
        for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 15:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796945592; x=1797550392; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=RlRf0vjcs++6A8Eaz6mFzGmTCONquWoIfy7r9zqubRAe3zsNK2wMWFArEJ86ZgGe05
         O6J9Q9WxDJmSVSJH0p9wIZJTcx1QACVT7VY09V/HoWSqNdBQTdV8Sfx/lNxpJ9hjfeIE
         lShnoKI7a4Letnd+sgGL07KRSh2c43dz2C3sjAeepimpsS0o9Lb0aGQMgceSqNCPNyAs
         vba2HTwW0dnFUGlwD9dzOrYB5MdJWAVsQddq4ayx4Kg4ZGkFqL1fEHuNcqmtYqddr0yO
         0FK5HkgueMylaFOWuthTz4NZ2dz0haie4IgXcn+ExJK35TNjvlBM20ulvuHE/46/1erB
         MJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945592; x=1797550392;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=I/ITJXnsmiSKBX+kF7AUiMs9RRLeOjNLzuThk+E07+D9nlbDy79VvJNMuf00rGggji
         xX7ogfSqZrol0PsI3bf+LK19veEdzAnjIzNsS9r4ya9XpN3nL3c2isBjtJyPea5OgCUT
         C28J8S/iamWUWim+oIsGP29dWxyy7zj9uN3X3FUUFeGhQBR6pYGnNNeR3r+UpxxUw/pW
         H1d1o02srWcHJ1kZZFCSc/ZY42AcNY3MUxctWuIIaKX47WLM6Hv38cuWxKtZq8XsYkKc
         lE/XX+i/mqJ1ryjxo3VJ68jZ9wdi6d2oL370eMByA+KKVcD4v7BGIzLJ8HhVKcaM1Bas
         dLQA==
X-Forwarded-Encrypted: i=1; AL+hErG8qxgZRI+8bFuqdvztWwumeQVyrVysxrasBwyA2Pq4MVnp+T6hOj+4mibR+rf7iRbjImNkjtxcwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHDCQNrl+33F/qY/0VpOEKl5Fq12uq796b+rqoKR9pM4xPpwvOT
	U+YdvmklrGIBuAPlMBKpoD09XGqNOeqcUJIQEHnAsChZhmsE88bHKscZvWlOo16RaIE=
X-Gm-Gg: AZFdTZcfyVWUTDPdGQNW40iHITXl6oU7cVrnhj1AKM8qi1wGw1hpWgLCQG5tyO2/8mv
	fbkViclia90h+Zgi3ONIvKUFRcmg/ePEcimOmjDGiB0xcL4pZV04y9BjR2O52npEvcnwQ1U4woh
	p7dvvsesqMzxDGokXwIh+jN5uWGBHalphJxUmiWhP/bZ3IT6mJo7sGqOQYxh/C/PPw0Nl3fwszh
	yIEjw2xAeAOxjnI1/yLuUPXuNMYwffQN9qOXCUBc8fiSdRLXDgRe+zRD7ZpESYhKlxboUp9xSPA
	uUjiOgEwWed2bgp65Mc8Oe7XrcZJgeBsQ319Qgbi0pu+rIjffSXsAM+LJenEKdSwE+rRvfCCru8
	YMBSJrzIIRps8izAZZQPfKW7H0iIcRm9A7rMd3armKd1OvcUq3zSv2LPe0Fq4Ji2NyMOLZmnvzJ
	nrvP+qGVWZ0bvU/VN5AepK4WFt65R3GgWJ+sf+0WiBZG8a/evUIvmS2J3/IDBqKOj2aaH6LSMM5
	yh6YVnBQeRl7TcaGNE9azTthdZur7SwFEDhIra2CHoamr+Cvt9voWdcaqjhcApP6CqmCK7P92Ao
	CZlNLvGiuy2LWpgW+vUVcEWc+Q==
X-Received: by 2002:a17:903:3504:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f47d36a88dmr4079415ad.14.1796945591773;
        Thu, 10 Dec 2026 15:33:11 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d9b8413sm2766425ad.75.2026.12.10.15.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:33:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yixun Lan <dlan@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 15:33:10 -0800
Message-ID: <7hecbon22x.fsf@baylibre.com>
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

Yixun Lan <dlan@kernel.org> writes:

[...]

> The DTS patch has been set in this series [2], Please grab and apply
> if want to test.

[...]

> Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]

Tested this series with the v6 DTS patch [2] on a K3 Pico-ITX: the
controller probes, the link comes up at HS-Gear 3 x2, and reads work
fine (~550 MiB/s).

Tested-by: Kevin Hilman <khilman@baylibre.com>
