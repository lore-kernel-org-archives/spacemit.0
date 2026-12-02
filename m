Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235524;
	b=ZsAAhzkK3tYtOWeZeGr0m2xkGdttwVqXf2xfVJt8OuhjkrNMiHHtXdq5L+qvV9Z+hQFl
	 TPpCNOvOzwQcliXBWIVg7TZoZGgCw9JNjt9+UWyfQVkscXx0/dshMHVuMiLNKT6CNULHH
	 UIRtakVwY333NXNZYsO7HoV1FP0bOvtBYgVzFxfVin12scjY8KfjHlKO9pr9IQlkw86Cp
	 UlJEauA8LA0e5lot65o39Z3Mm4yfqVIya2Nio0vSZeRoasYprGtTbVAfcWt05UuVreLPG
	 QwQCUAkbROsIDPKsKOiUI2GCqEwQy2y+DQoTxIIA5ZIJ8rRQrSWmkqJI6C4MAClM2wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
	b=AD/jqNv/lpdcZVakzgO8Fw8jLBFnKtbOGdR9NSnKDazN6BgdTA0Nl0rFHbPdqwDqMwmI
	 9qNxasrEN7zCmvZ65GKnHrNPrlnU7A0gq3QPwvydITwhLuip6GmiAU6Iyz3KJ+Ud+B8Mc
	 z9XyG2PuR0fL+zbLTu1kkbGsgBAOz22TWAdwGQEAMfm7ly8TIOQuhx1DpGQE7p6oK/UxU
	 hDr19LUy1jzWRuJpPdqJPhbVES698kuWcL24/Wb2qWT3ZdtPyQgnoxW3Bc7OhGh45B2c1
	 Qkz1OdJ0xB04eSs4tgHOa6z6BywQ2zbQJNydHhBVyyobI7WBXffCkrU6N4Ca+b/3yMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9tn875u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE0A606A322
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 18:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9tn875u
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so117512105ad.3
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 10:18:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235523; cv=none;
        d=google.com; s=arc-20260327;
        b=YlNcyQM4VhLwhE9tLaa0sswqTvjFAJEl2aEqVJqdH0Yb6W665yopjB4igIK4L5JPKL
         ERE7rX6deOHPfGiv/P5GEDgbHgM+TFxE/YQqHXWYGWEHF4tEi3BPnHDENXr6u0o9HR3q
         sNS06xderlS3NFqUakeZXRKxX92RJGxGawchuZk2DCZy1rT/ShOgs7xFT6rT4ugtnXxP
         LTJQqb1r2fnPSFTnFOTwfq9Z0KbKvl5FlW2AxD/0nZZ/hdlwfCX/eR6EiZFrkccshQ6G
         yCd/qEStRjHkS68omCv2/TjhnMMXwZ0vH/BkGNiVDQWlDsljIiqr0gPv1rlGpjwFSMNh
         CI0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        fh=8ZAJ6Kx9gtas8exlKkEQnGrqa+bsEQdKQlHcc8cZuxs=;
        b=XOFzvbrE2HMNB5n9gNsgUiE1SHbnbPh+YIY4nZvMmYvtg7EwqFeyHmOL0AQpCTff+C
         ks4c+LQWZormJryMvLb1liT30JRL+RQw6CUgq1Lgy73DPDC+ubmcw9grc5tNmQR2ikUT
         cT4j/n6d1U7SXJEgL23JdH/ul9OY6ijvuzc4HsdWatNbCtkPkE6xpVdCR4RQgWT8iHKp
         9vGgpMvA2k8DoVcaZfyxpA5VE49x/hw1p/HZ8BYBnGzFU1Sr7HqFXuLNdrm+cpFc2vGy
         W1VaSXVCrHl14BCpxMBcwNi+zgbdi0QGXXFi1BEeGJ+uBA+oyYI8s1HaaXJEFz5Ryznb
         GNMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235523; x=1796840323; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=u9tn875u/iMkBb4YtmSVd6FYnEqaQRttOKcnE3WYHoc9PDYXOX4pxko3ypvb7CBOiP
         Ftma9BiqgC83KCu49ePrylmTG+xQOvHDCHG6+cfkyy9BigSujRg3lgGAJLvFKe+jbJ5I
         NTF3cKaLGK7UbBy/JnFWIdD5hPJjlj7gIBT2Q0d+tqElhxWiINPgDDFR2FjbQO3/ChQt
         sa1b658QMZKJu9rrUY9Rj+lYQv1WvXsL3GcGSOoh5/cNOHUmBeNanLVk11VMdHejvatt
         obUy9QHdcDlH/IhAvQnX6ul8P1GX0No5ggfyalMVEFTQMOtVv5fNAhIAlJFZrUSWwTOG
         ihzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235523; x=1796840323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=fS4DNBV3j4EVWYN7Ars7KX28gxq3MzSImPL5AuoFTc+hLGleD0Ei86FcKxIykDiwJL
         rtZeqyu+VAD1N9qb5Ct8oDE3XXyTXYBNw+zKCZ/UK9QYXoWwROBy+sxaaCZWoqchDw64
         NZzqf97w+8CQ9gAsW9St0uZtbJIg5sWYdf+ep6oHr76BN4N8EKEM3A8BL6ViwRc4n5i8
         IypXo9407XGy7Ed631+cGO1f19JNF+t3c0chdBuhxvGn9EpPsb5tPHKNLqGJT5M0LYa3
         9s7Jd9GaISvx05La9siEOp0UI4upTw+X4B2e8r6G+6zoPGPWezrkxu7fTcjCBeDRDjIc
         jQkA==
X-Forwarded-Encrypted: i=1; AL+hErGCo2EhlqSrQxpU1t3gQag7FyRgut7lWzLKrBKH/ASfGo8vloyduM1DVWlqWBj/kG3zaebURe2XbQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8THaTePB0psv23H9dRcT7HWF4IoK7XgyWh1s2591p2MCc8wYlK
	3rTpnsfc2MYLGErXboCs4m45LmgX05G57XpSgpfXRq5rCJdPOnm0O+FA1ya6H1oDVxFu/yEiv7I
	m7e/TNK4bb8WRUUIOh0QhTNsplvl7ZEw=
X-Gm-Gg: AZFdTZeGlgx+rl1Q4t/yxDgE3ddXVLXM4Bbz0yTSJ3qjfoxHg1f2Bnk76DNKZ8QEkDk
	XhYB13yyhEk4BkeOTKnUeLZ4ku8dS0TPQgn56W5dBLfpjI+4Q/Yqbiz8Y9ae9hmD5S2BnVzW0qy
	w2xR5zssF8qsbZJY0jGtfP2DvVHvHNG/VZoBoPaaVJBu+balByU2n17fCyLr746oQLmclMIxxYb
	eCrDePwNY1rovU6axxeF0L1ND4gQ/QuKFIksxE8UglU3Fh/d+waj0Uzp+aawAOoeOJksvvlYNAc
	e8bcvdrWG/tH3+jRXZZFoxTTXxQHjwnn2QvrpunCODQyIxU7ekjzkvclIdW91HQflbtOcWGLKRJ
	bv2awAahlilgcl9/36FDW7wgNu6q2LIT7kPVc
X-Received: by 2002:a17:902:ec8a:b0:2f0:446d:30cb with SMTP id
 d9443c01a7336-2f0446d312emr467209525ad.15.1796235522902; Wed, 02 Dec 2026
 10:18:42 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260902-07-k3-sdhci-fix-v1-6-b15c5d0f64fd@kernel.org>
 <20260907155300.1411173-1-alan.tseng.cs@gmail.com> <CABdCQ=Mi3M8vGCYjURicNWy-Bh22qN199jOdHA5rEfTzui2b_A@mail.gmail.com>
 <CACwt7EYh9+MZHC7Qn910iOxvnjd42u_NoSX3+YpjQCxCxtY=6Q@mail.gmail.com> <20261201063004-GKE27669@kernel.org>
In-Reply-To: <20261201063004-GKE27669@kernel.org>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 19:18:00 +0100
X-Gm-Features: Aa3M54r4yLPLy-QIEHzBUGv5ej7KEmocitB8oHaHM9aXm5MMBZp26dziP8WqDtY
Message-ID: <CABdCQ=P6ZxREgBDfdFyuW7TMuuXJLB-PJ9Ry7z0J=7Rv+Vo2Kg@mail.gmail.com>
Subject: Re: [PATCH 6/7] mmc: sdhci-of-k1: Improve RX tuning window
To: Yixun Lan <dlan@kernel.org>
Cc: alan <alan.tseng.cs@gmail.com>, adrian.hunter@intel.com, ulfh@kernel.org, 
	long.wan@linux.spacemit.com, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El mar, 1 dic 2026 a las 7:30, Yixun Lan (<dlan@kernel.org>) escribi=C3=B3:
>
> Hi
>
> On 19:58 Sat 19 Sep     , alan wrote:
> > On Tue, Sep 15, 2026, Iker Pedrosa wrote:
> > > A jump from a minimum window size of 3 to 50 delay codes is quite dra=
matic.
> > > Could you clarify how 50 was chosen? Is there a specific hardware spe=
cification,
> > > phy datasheet recommendation, or test dataset across multiple boards =
that
> > > justifies this exact number?
> >
> > 50 is not my number; Yixun would need to answer where it comes from. Wh=
at
> > I can add is what the vendor driver does. In SpacemiT's sdhci-of-k1x.c
> > (bianbu linux-6.6), the defaults when DT says nothing are:
> >
> The 50 number is a configuration suggested from vendor, which should work
> for all boards, it's still an value derived from statistics, not caclulat=
ed
> precisely..

Thanks for the clarification. The vendor's explanation of how 50 was
chosen addresses my concern.
