Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021837;
	b=URxb2dD2FgXk0Dl8PpIuJEjC0I8DKGCU7YupOUr9Jz1/vljSSvFTLboFxOo82zZlYNs5
	 5lX6rp6xn+Sbru6R06hr+6WJ6CPxazqd5cegjvY4SwAN3DwsFou0axI35PLlEoB8l7fox
	 401nVbZVTstyaH8LKcGOHtUoVk60E7Ao/EMXFVkYeP7aZabAyLcUR5pQ3xC4BN3piLT0Y
	 97S+IvzOrsn6YAlRRik92jkvEZGFSHwRiIXVdnxg8msaHAdOsUPIJ2uqwb4YduXz+d3O/
	 uBogf/FLI9H3mFMfQ4VmtTxyisVFU2J2JBInORgvuFLCLYAm6bBZ5feLfo7+u/3GkRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:
	 Content-Transfer-Encoding:Mime-Version:X-Mailer:References:
	 In-Reply-To;
	bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
	b=FOLBGBRXymhvZKsuOpDCAND5F8wkE2xZTA88Ih4SqxwQwqW3UnuBcfn+XV4ZOuSbXHhm
	 b91m/l4NpIydeNTCFYrUJienuuYVGL1f5Q/NfHlq1tBE/GmbPvweoBD7fDaQpJLx+Tapj
	 7KZWww0uxzusgYppQxYu3xjqugrEI9vJoK6ZsvFqqOQKjAYb8LP5zPjmsBkn72SqrL1Bd
	 ra28Nt+QPHtQ5dUu94l7dUweCh5OlJoZfTO0mnIdXONFXO1Lxg+VZ1gXKRoISjzzPiH2s
	 dR15HbRNmmHUnICafVTQ3sMiGJxcr7q1rlW0U9TJrgRFvcHxJU30NTSKEzcU0MkuEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pmeFoSGS;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CD6606A325
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 20:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CD6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pmeFoSGS
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so454870e0c.0
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 12:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797021835; x=1797626635; darn=lists.linux.dev;
        h=in-reply-to:references:mime-version:content-transfer-encoding
         :subject:from:to:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
        b=pmeFoSGSyoqf0Slkkw/WmoilWTZNNOTQ1Gp4mmSXTQbBcT3pZ2nDiMl6w207KI417r
         VpkISgGiKkLD4rVAYy3b9AVRVBAkbvpJUZ9IVwjyS7vxCEKw6alLNVcy0C3xAVfwKA8c
         0zbherEWoZtQH6vtMuFT+qldLxvY6nJAChP0pYRAMiuBCN0pV/7sn0u8ZYvRmfKrgP46
         CAln83a8RZhre72BL//eBN86vlW7MflcS2DqJCyZfqhNhtQk4tUzyJbDGo/L98HAyufF
         J4lgfojoES4kBQUm315offNrJZIaDbH03D8I1eGv8720/iNBx/sI+7IpTh9ZaKn6hJ+g
         hw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021835; x=1797626635;
        h=in-reply-to:references:mime-version:content-transfer-encoding
         :subject:from:to:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
        b=ffE1GLhvN8ZCDXoPsq+6tHLqjgR0jjaBL8ocgEjjjB06lczW1DOuO97wViQbKYCQg9
         9aM6JbIjaxgVJJXXIQVsnITwor6gl1wpTSbYlEBlEwTpiJwBmAD42krcrp3Uoaj80uuk
         kSXxXguanl24GpZt5+B2goFbE04K4eg1WSHX3lRdt4Xot+3sl63FU1ANyQKBrE/rLasH
         m5KFkRfK+qUTNWYH6/Pym/9OpRPzD620W6u9Dco4+0qttsT3biPgnPsRm8zt2z4ZmDjY
         kn2pBHUdAGsP89n7ma//QHw+JZ6QUH6sGnjQpmCB6bKS63BBNp0HEBnUqQUrM7ukLbtm
         N1Aw==
X-Forwarded-Encrypted: i=1; AL+hErGktt8FsYhfIUFAMjC8rtKYc3r4BzHUBEmNr65rmaIs3gn91+JeEeu9WuFn0aUrm0gWlwwv85qM/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQhBZbsFp5w3Rom9SeKR0mzEHjUmNSCSkl64pGQb/DUHLDzgop
	kFB2x17xEBOEQcYBodwpcdjyr3q3vYCVsk6iLC62pd6MYee5+CN2WsqFHZijNLXEiSM=
X-Gm-Gg: AZFdTZfEMF9ijCeJWpErg2Ax9a9L0Q4vlc6I4GP9BQ6TUaV5Bwld6gBVIWm3ltbr5Z2
	+R6AAeKJo9A2BmTgP6j4fJux/vpzwOzC1V9sRp/AzG/+aCYMcWIJdoESrRThEdPl1ilwXVbit3p
	07f1k1XXxFvss0TZzWnCewMyZEoFzZwKTPmovIdV3CV70Nt81wPC1OifZIYLi499yI0K6WSXiPX
	qg4hR0j4r+0f38pa3KCXXiWLaY6utLOIAwgu/bduIHVypHRpuQ+rjuTIZ3TtEELpFOPPyxnbP3P
	ZIhLyCxPDzX7jGx0gB6M93vO0d9qZRBp47GTllq4XPMeNTGVGPhh93wZcVFlvb/lo+HHPIgSHkt
	AROAgmhl20m90WJN02fhOViLsyywGFofCt3mOy70DkvUGK5MSvHsYWq2tZVv0X4OFPRqRZege7z
	WnkM+Ou1cW7kVGLUTDAhbBA3wfsDVC9rqMugxnuvKEKXU4qw5jrrPk8fNqOr5gB2fDnUqWf4Ll4
	gl0Cmvquzzp7xohAPcwcZErh3/ZyZNnNJrHEIOe1HpWVpdF6O7ShYEyoUTjbrMqEY4YI/Yci7Tc
	CDDowTRtqVfRov7KUwR3p4WUdkiLdsLAEgCajtqViKVCRG+SWMlyGHNaiV4L/nnD
X-Received: by 2002:a05:6122:468d:b0:5ea:c9ab:bd86 with SMTP id 71dfb90a1353d-5f0676a9482mr3364150e0c.21.1797021834991;
        Fri, 11 Dec 2026 12:43:54 -0800 (PST)
Received: from localhost ([2001:1970:3847:e000:1977:be2f:4a71:2892])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c638f3csm186339e0c.13.2026.12.11.12.43.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:43:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:43:52 -0500
Message-Id: <DNI72P3YISBW.2D1T7ZMVF12PH@baylibre.com>
Cc: "Trevor Gamblin" <tgamblin@baylibre.com>, "Hung-Chun Tseng"
 <alan.tseng.cs@gmail.com>, <linux-mmc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Vincent Legoll" <legoll@online.fr>, "Long
 Wan" <long.wan@linux.spacemit.com>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, "Iker Pedrosa" <ikerpedrosam@gmail.com>,
 "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
To: "Yixun Lan" <dlan@kernel.org>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "Ulf Hansson" <ulfh@kernel.org>
From: "Trevor Gamblin" <tgamblin@baylibre.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.22.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>

On Tue Dec 1, 2026 at 5:54 AM EST, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.
>
> Reason for the RESEND:
>  Rebasing on top of "Introduce tx delay DT property" [1],
> it would make sashiko bot fail to apply [8/8], so decouple=20
> the dependency and resend base on tag v7.4-rc1.

Hi,

Tested these changes against a v7.3.7 kernel built with Yocto, then booted =
on a
Muse Pi Pro and a K3 Pico-ITX. No issues seen.

For the series:

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> =20
>
> Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba025=
@kernel.org [1]
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - Fix clock defer probe error
> - Fix pinctrl state check
> - Add macro for tx_tuning window limit
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b15c=
5d0f64fd@kernel.org
>
> ---
> Long Wan (6):
>       mmc: sdhci-of-k1: No pinctrl state switching
>       mmc: sdhci-of-k1: Improve power control
>       mmc: sdhci-of-k1: Configure PHY mode
>       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
>       mmc: sdhci-of-k1: Improve RX tuning window
>       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
>
> Yixun Lan (2):
>       mmc: sdhci-of-k1: Handle clock probe deferral
>       mmc: sdhci-of-k1: Drop duplicated voltage settings
>
>  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++---=
------
>  1 file changed, 66 insertions(+), 18 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6
>
> Best regards,
> -- =20
> Yixun Lan <dlan@kernel.org>
>
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv


