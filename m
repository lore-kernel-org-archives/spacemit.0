Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=EpsDJdRLGLcP21jdLOhOPj2K/HV+QYYXovRtYUhFOeon2q26kMYnZv7HKG7vsc8qFb8G
	 QcWv4ZExftFdEEDP7MYJTgROdcC4tIroEHKWEyZSAtT1dTg+EzE25OIG8pqrXmKgKg5By
	 hAyn7y9zumMgNzWCp2dZw5jFQKFtR8jE4CUWzEY3t0jAT8u1r9XDOZ0EyMesz694zBzd4
	 ugNQl/P2qjBS26VuMmGnkb1SGcab2kOZaaDjdimbKiZMLyMqHftCfIGMZeXUM0uE/xUdV
	 HhI12igd6pOXJv+VEk0BQJYkykcPf8mgWJvR9wywfLHrH8J3gpWKNhsyzFyLkfK1rNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=j6bWbluup2gydVwCBz1aEu4KIcc7jmJNutteecf93hSnW848n+LGEhEtYm5kIey2zd68
	 qGl+IXY679eC6tAsd+hiBwnI2k42jJWuGn1gS+q0cKPHqwc54w5WnIpsuQ8q3d7kHEbYb
	 MPRF3haYW+Dg7QvVmXm5v0dYsMH2bRASBw5tx7kI8ii7z8eBnayKiBfMfAZnW+eRRkdbd
	 P9+Gx0+Ho/NLXrIEGn/CccGNioKhm2ZC+6S56MmteN+hj5ctgxW2srXGt3zs6TAI4awko
	 4i53jiwX9ysloh6kLEjGOAXcEamgNISDyBYh7sl2anIneYEyjFtyACGnh+UzpMCRyAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JLoNboSm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38C6606A325
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JLoNboSm
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9496577d4c4so1463570585a.1
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
        d=google.com; s=arc-20260327;
        b=oBT4BoPumoMTntDh1bfrkpkktDwjHzv63Y9P4e/KIJNU0nH9QjWn3hzrs+KEBGPB5d
         nsjlwGBGtYv3MhmUYtGQXkZF3XudGzMNGq/LRm6WXvb4j5Ndrd3x2zJmK2WYg+jqsezS
         WGSy4D6izvpshy0/oLOr+mlkOlGsFUXSLslamRVZqGPBOAnPOFAzxzGATY58T9nXh5JE
         FT/fAQN4MYmU9Ie8pBSOk1bbrcwhsb4ATi9gVj4a0ljNo+A5mn/hBIXkI6NOeVyPKxT6
         pChmo1EN2dzSmyy3vlR4fDmpbrOJiDuo1Y6Y2SvNAgqMtCiuC7d1pak5TkfR3/bbGWzL
         cwfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=WZNDggLBvPjuKUclJ+bzSc283ZcWJwEF/pxxqkya2G4=;
        b=T2tEaHQMqsHQRyIkbecOPA/Pi82LM+WJc2BWOdc28b3OmVx5hUKsz5Zs0n4bb4s2rN
         Ppg/WE1omqRycmE7dOdQsPKHeQAFFb8csfadOQDgorFm9IAofb9pguOH8aPzU2gpiNRv
         EymPWOR8Rx3CSOwx8gZVAfwJPrtGXQnY8EqpSaeZguQEVNuX14ABd4u1igx15nB0244B
         hLW4J9/0/xtHYrkyhaLlZgZn+PMPQ7mpk/sbrjo5Lr/1VnuwAW7ik1S7Fol4A8ad0N8D
         PbXC5tdhYzBONJ+nEbC9VbnFKDiwFbEOrFcmcQdvdpuW6hXXfYWne1UIskuI2isU7NFa
         lBGA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=JLoNboSmEzPVzVE0Q0quPYhPs2fbQD8NjCo3qnHiHEwCI/WBxrNBQMHD2uEsXcNn2r
         X6sVyIy3EvO8a4wU618pOpEo+/k71zDeetFbzwVgb8+FHOYo+F9Sh/f35AXmZJQOd2UW
         iiJ88H3CMij4JKayWxciht+tJ+iLkFmuH54myRhz5KcYqNuFb13mDN91D5PE6ZOpr7OL
         U+Xwi5UN4UUOUikix96SfTuU4MBwqcAp0ACkZm3wkhLIRY+iiZDdy1oUbLCpg7W6jM7O
         DkK5WfjGubO/5q08eMwkWmIsM8g+hbhRPRxeveIB1IhQEpu+xuoMG3q//RBl7QUCnMYI
         29Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219061; x=1796823861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=idjun9P99/676oPpgXTBbus42SF85Mer99C5fZbkjCaKPBuNlzVKkbDSzJLTTkuSgA
         nZZCZgMAg+l1/5U3oGQxzdWz6H4QSN3iaD+HC/sLYjz7rzHPT3NjzFqVlhAz+3YQZ7iQ
         OeS4n5iluP83cNit6zNP49hQPhbcgE5XanfiibiixTjNbw4iUa6si/cCqWMWw70reNTi
         3s6jcy6/Ft5IuELtxfzmM+BrkAQ3ALydCVNBiRb8WoGEx4ZYbg/aauHxm1ZGGlOJJmP1
         R/FxW1w75Z8JvDmIQxwCQQCY1tCsByZHMeCDqfBybFZ3QzErO2yKr+JPx0d4sC3NjAHd
         kCdQ==
X-Forwarded-Encrypted: i=1; AL+hErEmbH4N9N5gVwB+fIitaG3YCmRRg4l++5TUFQUN7j9UnWUOGib56bVH4cvrbj7BvHiQjsIRfEH9Hg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+vtjRZTrErsNUikZmqgDU4Dcd+of9Z5deXBpYi+nCFWyIVO9ta
	scWopfzLPX6JGuFfc5c7afeNKU0CrSzzKBVg9gZL5vQO7zztDbHU9xZCF9RgM72u2+4zgVZAuev
	tgJb1KDDiXAeEOMLp4ZJ3tUcRlsi7eTLv9WJIXSeiig==
X-Gm-Gg: AZFdTZcUp+Hss3qab08qGBqTHubQOFk6JMy3mbmiJLfjwchtYv187vezG01WiB8Acz5
	vEsh4ztDU/TAAgxI7RtmaR+OP68K53MvwpVD2NUXCyjAcZVzx4yY+OiB1y2wY8y3Px6wRSwwRc1
	rW0LqciPjNtNQuuwX9W5Gcm0DWr5jCZDmE8GsMJJrA0i4i+G22HZJrFvG9PYZYQfW2cn/W5PNW1
	2UQ2Qlk959NVRYF1EfJtFYYCV+/trN71QD1sP/Fyx0CgHEBFdxtrEuF2AscOM5cAprPLeLhTdrI
	67FKBI/CW7QvLMW5Tb23nx2+4BObbrm/dA8t/WNLKdtVOnEiSH+SwDQEms8DLF3jVC1ksyBYfNw
	8ld+mfJSl69jfg9l6tndtEgZN8h2JoCHGnp3aOEZiyrg1qd3QfqqvWzJqnocThKdMGs2tVw==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
