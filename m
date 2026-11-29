Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795933661;
	b=yF/51af7LL2rqtlNPwIZGsO+H/Z+SuuxvNctWLr+UM9hPPTLFs01CqhSsEnPqn2qUSRK
	 bWF50gb9AUgbRGUVYIx4q3euL49WzFZiU3S+t7yVa4lqchoYUvMOG05TJ9D5gQxRUZzGx
	 us6klLf5n0QKiLqyxkI3m/hWyI1T7G2PPQz2zLuJSXUKtKG+yu382KFXgjFz0OLM0mAES
	 SP2YvHENYrZECieYcNQcyN1BFWD7C6IBcLJ0Zlb5Eo2XZVgDFoliw06uL7woz0UdYypGR
	 VhyD0FVWTx/fF863hdLlzC2HoNxqquf/PmOcMxKJeTclx9366/YF0PogZgJ9Qj+YwjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
	b=v8F94L+drnsdhXXgV5qyTH5Uvc+UbgTbyYktn9RLPXtm85ezACQTuse3zfqcuJj07x6O
	 Psjg8BKzyZR7gvJmoOl+Y4r3jCVqmBSXR6aDEtLZtQMHo2MCp8amOfu9+JgaSTGYcqNfZ
	 szb52DFZEaK9QMQuz3KbTRPfzihWDqhcO4OxleIynjfQq4CA36dLtFwWd4HunqFg4Ne69
	 rkF+Vnl+DOz82G1/TwX7Y0KxoFL+en1VLW5XKBKTBbgGoonb6+/4UwXsCKT90gJKpDmbM
	 BdBcxnc4mVB8ov+Gagpetu9NcFGJstln7wh+EyK3JBgd4aS/qiJy9vUk/2kPH3rghVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6H0UoVf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111A6606A31C
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 06:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111A6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6H0UoVf
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e2ec4b42so48206897b3.0
        for <spacemit@lists.linux.dev>; Sat, 28 Nov 2026 22:27:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795933660; cv=none;
        d=google.com; s=arc-20260327;
        b=mXp5FvDxP3lkUABUGW8oPBR+586WRE4kczGRknWJuZR8mnG2ItRjDoj80Dp6pPtMv8
         aEuuuuVjba9p8lp/AA/xoIejQGx4TgMC3GaI4aabe1wUm2T26XWgHSrmqr4S4VdloPTA
         W3os5Yk939r6j51R0eFPXf61kuSFNehEyrsrrzbolkDmXBh4gdA8MfkUSR3N+JBlsA8g
         zkt1xFVGEhctCf7cMmZLwBx0WgixzPeaEUMZjrMg+QqF3pcx3zQ4ctItQYxoH/yM0jAY
         L2HPtmysaosukxmrOzAMeQuqIMeBd7zDCmTu5aZb6RU+jwWGPebqt7w968Iw+/zoo6O+
         A0dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        fh=fFlCdXo9ttCr+jAkjadyJ3Ibso6ax4Eggj/Efz6QkgY=;
        b=WmQoT0i5ci2kuwvKvY2QKcpT5F8LLHgWSOLP+yFKuuuhJ1ga72b8gGld1Dx4Uq+JOD
         nQyQ5j+eI1KmVHmRBHV7meRzKDz3JjMGnFSJO1NH8kw/jrxp9bJdt2aWrb/ShUuVX1HV
         pDREc1uOkmxqtd7O8Ib5B4DPlpwn96cwQWPhwQNUZ+8j5d34o+6bXA8aBgTBprwTb5WF
         hz47TF4M0muNFIGuXS8B40Vdto79QtaO/l8JF6P2K3l7p7eFVzmlTCIlcZXox68Ct0ct
         CPxVUPU6GQt4hBQUIgRwps9HTMG40mobKUuaR6BdjMPMOKBgaCVNk/+c0cv0AWjIuQ2N
         Cf9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795933660; x=1796538460; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        b=F6H0UoVfAZGmwjX3ZB6VvxzWT77xG1Twn7bFxkNt57vojAB3nN46isIm9WlBvrpZY7
         wjCJaZ3AJBidEiQhhK6VSnohMv1In8SneTsXx3+KjkrvEhQAzVDHqLev9ytGaE3ltUck
         9RbgsUAJKfQltAGCBcPP915yQcn2SCTLltDM2buTzeRc/Z59C6cxS5LKIfRXyVEqJb7w
         B5xIg+QjGepyxSE4L9gv321Zp/KLMPUuKwLjVQQ1I+TBBb/nLckX786NM6vqJPxL7yFy
         mww5QN+TcfDMP3vnwiZFx78mMDcMfknbGT8WzFgdl/SnQ6Z06Ar6hxwO8ZZq3qPwImCx
         F3ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795933660; x=1796538460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        b=mBBE1a/WZng5g0bGFnwtTwelj8rRjDNNK0sjE4ir0Yvq+dSolsfM7L1NjwH+rQk4T5
         XynNKlxa+jBK50r8QgX1+0ritsxk44q+pAOWPiCxJqY78pb+jCyXT1p7KOCia9+MGBHE
         KqmAA2klyg0aMjundeCydIBvDEEMxqMbT96Uz3OvfBgxNaXYGh9xTYykL5c2XO9drYVY
         eTA5Ng/eucE/na84FdOIBaRgeaok0nVnodOH+uRJzB4P1r7ztSqtN1GRsOXolWYLkUWJ
         WS024mOcLnTIhBInmZutDhNeUtuORI4zLyvs6gyNdAsLU4jvgfu84a3FavRTf19D0iOe
         R7ZA==
X-Forwarded-Encrypted: i=1; AL+hErFkQUnLY9F6+LLoOrLNH84oX5ZXacPrlsXAM8VWQVj0bEx4Ro9EfmMO1XBQd9ufIWWI9SH6mBaYvg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8nBEw1Rp+o5RXfuHg6D2yD9hXO7xcXBhGDqzpCcl0qvbgjN+sU
	HvCknJt17Uo7oCUkJj689ve2jgu1ydhNcppxG1r73s4zF4zedIkAn+SIJeZxkyoHALsbbMbALKp
	N+wEK6xjw2cSlH9/nA3V+Xs3EqLg9Cxo=
X-Gm-Gg: AZFdTZcXnb+ixpZV5qrI8wikp03yzBevaXwTQNiWOMQzFuuEug9Fwy/CoVggUQq0ifG
	Fcxhs08VMdGSd54hhV0Ufh7mhE/GQ0FXK+DXjfiqzrA9uaIfKqdmkRyFu7x5o7eSsX9O+aFKKhI
	4tDYU44dQD0yGI8p3i7if1FD+6w9ImlsB5LoIK1Jc+UMCNCDJMk77HHgg9a5RPj2kIXNYs/T83Q
	t6BTqfBSAughozNxG231tWmXGuNgpYMccVpApy1fj/zrXu8l6jb5FG6rdsL8iMCfdvZ5yHIoo9s
	cIOMwN92fFIKFmvvprgYon4Ns8/wnmBvy3fxn3V8Ksbu0pxXmk3l4jgz3LyQ6akBRPzPbROM1Ll
	oGpWSppBlnkj7mhnlqxKg0ri1RDQsCXOJPsl3Gps=
X-Received: by 2002:a05:690c:4a05:b0:8b4:f721:fd62 with SMTP id
 00721157ae682-8b5204e1c88mr115387017b3.48.1795933660072; Sat, 28 Nov 2026
 22:27:40 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
In-Reply-To: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 29 Nov 2026 15:27:28 +0900
X-Gm-Features: Aa3M54qeOX5tuclyubOk4Uakof7n-2ChFNHqE7JpAi5PWMMuEi9B0U-s06-96NY
Message-ID: <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Yixun Lan <dlan@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baihui,

On Fri, Nov 27, 2026 at 12:41=E2=80=AFPM Baihui Liang
<liangbaihui@linux.spacemit.com> wrote:
>
> pvr_power_device_idle() rejects runtime suspend while the firmware
> hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
> idle notification after rejection, so no further pm_runtime_put()
> arrives on an idle GPU and the device stays powered indefinitely.
>
> Move the idle check into pvr_power_device_suspend() and return -EBUSY
> after pm_runtime_mark_last_busy() so the PM core reschedules the
> autosuspend timer and retries until the firmware is idle.
>
> Factor the power-off sequence into a helper and call it from the
> removal path with runtime PM disabled, bypassing the idle check.
> Power off before destroying the job and free-list ID arrays, since
> the IRQ handler can still process firmware commands during shutdown
> and look up free-list IDs.
>

This looks like the right fix to me. However, testing it on J722S
exposed a separate, pre-existing issue:
- The firmware doesn't seem to report ROGUE_FWIF_POW_IDLE after boot
  until it has processed a command.
- Without this patch the GPU just stays active after probe; with it,
  runtime suspend is retried indefinitely.

I've sent a fix for that separately [1]. I think that one should be
applied before this patch. With both, it works fine on J722S.

Two minor things:
- The Fixes tag seems to be missing (as sashiko suggested)
- The reproduction steps from v1 (repeated vulkaninfo on K3) are no
  longer in the commit message. It would be good to add them back, so
  it's clear when the issue occurs.

With these addressed:

Tested-by: Gyeyoung Baek <gye976@gmail.com> # J722S
Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

[1] https://lore.kernel.org/dri-devel/20261129-pvr-fw-idle-after-boot-v1-1-=
f56572cc8f4c@gmail.com/

--=20
Thanks,
Gyeyoung
