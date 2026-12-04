Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380247;
	b=c3YKu77k9bPHPk+vaE3IYz4RoH9rD94cthywrLTP9qBUoDljLLloXQfzkXvKlXK7kD0X
	 wY3CxvGnA96CqyBeITSBOyGjHc8SxNU6yQpK0XLT7JqElcpJlOxWx3u5uyuLmvFQ8NvBU
	 ozGBAn4KGoHZWhKYUCl6CBrtMjol8qm7mG38/jy+wLsdyY9Tdh9G//nLisx/IPcXrjrhw
	 eGi+h/5jtyrs3qChlz9RuPKLm65NEB2eMHknMaA/UPMKfj1d7nohecFMoVkS/lFIT0PJ5
	 /9wM+X2u+YkXb6fNQj1MUm7PKjIwD62+WcEU1dNAe6/EK9hJgRt9s/sxZiSpAStbVeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
	b=zizSF67QA/VqS3C6Qqa3BdnAE6AuBhVsDZsesu94MzxbiQ9OEBdQRNuL7gBd7F4juPxp
	 EW5th6WycfLLVyY9rXKo844Q1ogmgP5kmwmxsE2JIBu0ReurQ6P8+Bj2GY9PTe8RFmTKz
	 mv6RBOS3V+4wG259Ft05xwgM0Jhm4oUsePBJR4Dlao4lOWtiq+XmbUI7idDmd0NeOkNyK
	 JuoEZEv4VALtr+gves/vN85TW/81fbdA4sw8Xg7BQOkh5RlDWc0G146Qzrj8XzHuUkYuc
	 Xi54rHJxl5UCNaU6xvQXHMUc5BzQxkj1UKaIr+XGGAk4yl7oc6ApL8SfBK5SwtW0ZTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exein.io;
	spf=pass smtp.mailfrom=exein.io;
	dkim=pass header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=WCKEadOQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7386606A32F
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 10:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7386606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exein.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exein.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=WCKEadOQ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1120702a12.1
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 02:30:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380245; cv=none;
        d=google.com; s=arc-20260327;
        b=AEYDLxll/JHOYnJvYX61dx5/MsuOLyvLIYfuSY6UxuTp3tObbSs0SkOnTstUyBWRJE
         vtUCzBxOaHSia5sP3j0IQ/UEMM5t6oDo+0++LSfQn70togS0c146r8kIGTlGak3ZCb+N
         Mda924BzOVfoXxlekHd54ep1q6+C2vpxJsrUrgXZJQM1Eu48H3nykUz/lNVWn0S8oYps
         2utn6VIvvIL07/I5Sa1/erMkyRJnqB7Hq5yEZ0Ca+pbx+kVikmqu0J1gqOM8cmeqQq5t
         MxJwsIq2/v6LEewP/GiDHq9hTfGiON+OVmj5k/3B11wfxvImqFQ73rDpyAdCeKK5qkIj
         1/tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        fh=JdNaYL0r3FhNxTUKaa/fUAT6Ya7trnKgwJusxsOuehw=;
        b=TRbJU0aorKCIGNBMVITtw1CSGIy27B2GixJgOdSkl4bHZlszylNRlyVO0+uMC5DWeU
         3owIFyVGiE16v8QoGbWQKv8AD0d5IIN0Og4O3Iejl84l7G4Z9ibt+O0kfOUujfnrt63E
         WQ6hN9wr5bExBlNMFTUNPCV8N1k26FjtM+ZupFuswE3xMDNJmUBzByrHE4F6MRVtJkni
         PvMf/pIcNLYtp4B4iFUsZIYsj1G8dlly6ts5hDPN5Z1dZovesjfEy+Ae29x58IJBn0X/
         vQ6VdOL2HcZ9WjHFwPgN6rUD+GJjqtP+VPg+OeqyNOubv8tmMTkKrVTAeambR4Mo2QJU
         G4EQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796380245; x=1796985045; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=WCKEadOQgHw0QI0+UMjCDY3BJQxKtzaxdjoEo0Z9DX7lD2OYUM35YaCVE4dRULszNI
         niVuqSImKIIyDs/vahDlz/sVECa0K7GVHWfVO8LVzLm98WigSjvlLY2E19lPs/0Y08G9
         Vl2qJFAnLBK6vYHumaCaFEddtO/gEonB12meY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380245; x=1796985045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=n3MkkunEPM63IrBB/QmY/Qsaq+rd+D5t4kxOzyA81qAIV2jds9S/Qg7OeaO6mzFjZ0
         GeB1GFTM43F9RIV2XMfb3mUNJ3qJBFX5l59afSCULHdx7729jpQQRlOsRBUN0s/akquz
         wqipyepjEzfZWkRIfGwKc18przEHM6JJ/fPelYw1qQ0c6X16YxiB4SvOd0P36dP5+es9
         ugBFIPH2SJQtcZjbanCGOSPUWsCU8C3K7PJEJXEhlizcAUy89zlDK2yN6xG42GdE53ce
         oEVlq1i2WVLwJX9m7YqCaI8S3vAmABFnU7FAvQ9QU/dhx6GF2AT0g+IF+LgXrtAmiOPu
         UKlg==
X-Forwarded-Encrypted: i=1; AL+hErHu9NX5H0MeYzAC2bGm09wYh24ODmhynKA16DX/ufRayqKoMDT/PmNeSIBXksMdK+AwgcmwhX02hA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+LJ5qd+YQYJlbDUvho3vW0UNc7DbapDCWG0FdYPBDZ7B9ULao9
	hiZUdQ+tmfn3JTH7XOPRX7Tebkte/qk9xNBqeRWl0y4tvDMc+oS9Ntp9Yu0zgLyXQPfnRURCX8s
	9LfEfoDETmgjCTD0NuBtv/D8qtJjJw3WH2LMsHWuL6w==
X-Gm-Gg: AZFdTZe9lhK47U1yoihfP4mmZ581q3G4mQLLYKlB0z17Cz/vfkD5vuU9rr6ose0Z337
	eAOGJov64GLiK6gq+hMxOv3Qy5HhffPK+05Gyh/3JbvJ5dAvhwQtQFPsInIFJaaSOfE4aX22H5L
	Zny7KHJpqL0ZLC8GWH0lCXJm+tuhm9OCPihX3b1YNmlPkmmV4eooe+3N2DAowuLXiOBWWqbTMGa
	W649vsUwQxoBy/3Man+nn0nK7/Vc2gWqB5LUxLnOCeNycmbxLOsnQla7YEF9/MhTWgCf7Dh5x/s
	kQ//CTxATNbNFV5A9psvAd7Ou+rxaluXvajL4JbUAiKsatYpchHhaRQhsVX7K9TYqBsraFlJf5A
	crJiTxoMRVvhnA64JDaQ09g7K8eNmSYLjW6tldqeq9bZyPlVghM7i6b2YNQohWUz+zlOzBm4dLM
	SRQurnuN6JtpRMCso05gLEmU/H42nPWxoDOEz1npglm57rMCvb04PUzVBFpFgtMXUFqVW0E/HRq
	ALEHIOeAg==
X-Received: by 2002:a05:6402:4441:b0:6ba:139c:47b2 with SMTP id
 4fb4d7f45d1cf-6bcc11418b0mr1035877a12.25.1796380245078; Fri, 04 Dec 2026
 02:30:45 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-fastauto-v1-1-32ec8da5af04@exein.io> <20261128004417-GKB27669@kernel.org>
In-Reply-To: <20261128004417-GKB27669@kernel.org>
From: Thomas Roos <thomas@exein.io>
Date: Fri, 4 Dec 2026 11:30:34 +0100
X-Gm-Features: Aa3M54qJfB9efG0aMrxuhMaFfScR7rSbZ5zUCCzpGxskQhk-kIcXe9cxP3X1zV8
Message-ID: <CAPgnmdx7hmLp7pQXGBZpivEdpCkYvVEjoz6dusnO-7V7NYWm5A@mail.gmail.com>
Subject: Re: [PATCH] scsi: ufs: spacemit: k3: change to FASTAUTO before the
 FAST power mode
To: Yixun Lan <dlan@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, 
	Avri Altman <avri.altman@sandisk.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending as plain text, the lists rejected the HTML version. Sorry for
the duplicate.)

Hi Yixun,

On Sat, Nov 28, 2026, Yixun Lan wrote:
> I actually do get report of this issue on YMTC UFS chip, but haven't seen
> problem with Kingston UFS chip

Good to know, that matches what I see. I only have the YMTC part here, so
I can't tell whether the FASTAUTO step is harmless on other devices.

> Vendor provide similar patch for this, but I'm rather skeptical on it
> as a proper fix and ask them to clarify with IP/UFS chip vendor..

Fair enough. I'd be glad to hear what they say. Could you keep me on Cc,
or forward their explanation? If it turns out to be a PHY setting rather
than the sequence, I'm happy to test that instead.

> FYI, I'd expect to see basic UFS patch merged first, then we can address
> this issue separately. Besides, I do have several boards on hand, but none
> of them shipped with YMTC UFS, so need someone to help reviewing and
> testing the patch.

Agreed. I can test anything on the CoM260 IFX with the YMTC
YMUS8B5TH1A1C1, both your series and later versions of this patch.

> I'd prefer it iterated as a separate patch on top of mine, thanks

OK, I'll keep it separate and rebase it on top of your series.

> Just curious, is "HS-G1 rate A" mode stable without this patch?
> or any specific change needed to change to this mode?

No. I re-tested today with plain v8 on 7.3.4, without this patch, and
limited the mode by editing the UFS_SPACEMIT_K3_LIMIT_* defines in
ufs-spacemit.h:

  HS-G3B x2 (default): link lost, PA_ERR 0x80000001 and DL_ERR
                       0x80004000/0x80001800/0x80005800 in a storm
  HS-G1A x2: link lost, DL_ERR 0x80000002/0x80000001/0x80002000,
                       PA_ERR 0x80000010
  HS-G1A x1: same as G1A x2

In all three cases the error handler does not recover the link and the
rootfs on UFS is never found. My statement in the commit message that
HS-G1A works came from an early bring-up with additional driver changes;
it does not hold for plain v8, and I'll fix the commit message in v2.

With this patch on top of v8 the link runs at HS-G3B x2 FAST with no UFS
errors, raw sequential reads at about 1 GiB/s, and a 256 MiB write and
read-back matches.

For what it's worth, the SpacemiT U-Boot on this board already brings the
link to HS-G3B x2 FAST before Linux starts, so the device itself is fine
at that mode.

Thanks,
Thomas
