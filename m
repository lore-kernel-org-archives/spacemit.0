Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613946;
	b=YIoCmrUkrp+Q22W/VAue7vI4lWNo+MksGpDbiSi9gLvOd6tldrVn7Q+AHL5deDFhAwP8
	 zdELXRQEkL6IosOFdg5KHhiG9j81GrciMBcdR01y6Jd/rhO+jIlYnYXjFuDPJkypU9Zqw
	 qABmYOLI0hmWf8/qvCc6UG5AZr5L+8WMtI71uHOnLpERFwtiZB6jSW0/LV9j3Mbf8eQdX
	 1KCwNNKSEoB6gxwmE9dgTleKKd2RfZE9+1R2nwEshiouTwARSrhPoh4W9h17BOt9EFbQ8
	 duLcseteSpIJ1oDONKY50hcRYQFg9jOau9tndeIMk9u34xeQZl5Q/NLPsfmaxPHjncA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
	b=kcMn/fDauiFt7LS+KoQFRL5yCLpMgc5r+Xj4jpfZvRwhBlJgUswaLOHy7jEBhdah81D9
	 6VLZQkvgMwZ6rIFbLHRYAPn9XX3yKqXogYMRTzdfROqu9s6cx8Nhjd50WU0+3zjZD8GMf
	 YTlOJMkDtJd/HsbX6olvXt7qDArUCfutbwoV9wDeVrqA9xbMYcnQjNltGGLcuRv73uk8K
	 l4UuDf/bH7bEK8kJMsoos9BUAL91Si5fM6MC5P9SVscEaYZN55HRardO216qTuEpoTDgJ
	 5s2D5/wlk1Nacy4EVFLk0s1q5stz3m7Qi/97JRekKZ5OmoRK4+TgJ3Se5tWKk1iluhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2IRyRb3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DE3606A331
	for <spacemit@lists.linux.dev>; Fri, 18 Dec 2026 17:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DE3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2IRyRb3
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso20556001fa.0
        for <spacemit@lists.linux.dev>; Fri, 18 Dec 2026 09:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613945; cv=none;
        d=google.com; s=arc-20260327;
        b=JDva0g6Gt8lr90OiE7HxBGYvF24koWDoXdcSjPJ9Ay1DtIRwyW0CyFAbwotP4tg2Aq
         HrNO7tWy8yN4babfcLhHz/xLcK+SIrH8ujjQpkuIXGuk7/01U2PYND6Ikv2rdYMKCjo+
         2bMmR46VhvPpCnzMwQYbuAJI/9skpijuITkPYOmFArNXhte3RQkOxiyZrVyT0hVvZnRR
         3xtcli2VCZH8/tvBD3fszPiw2TKMKJA/WgTEf8oaLClLUWq92CKt10/rrCp3uOqNe1Be
         KmK2mTQl8p2+Kyu/jv9qbk6sKlslOHszNcrtfg0kLcGbHMrkQS/yFJLgPYCgGoR1ZnB2
         cXhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        fh=jufP3fkbJ+pgq6VqCe2qxgb+1N3rjPJ2jhHAmPWZCD0=;
        b=kktAHvfxOIL4UkjPhKzF2uygqC49tn1SenLBoiNg1QvU2w72Ok/lrZitvQYv37zuSH
         UEwmn7FQiA99K1Wx/E/8U51NiEuwyKiU6wu26QrwEb5tNuueaEmVmVYJHkacAoYLfOum
         EeL4bbB+ZaShC907FUKXzox4WSShRVh1vT5tQ4sruVVjjW87Yzfy0klYN9KxeIKgfI7M
         ApgWjGchFjfQbR6cC1+10Bo+SN6ob0qhSWtUWuofWw6E9r2OaLJ2Hw2KDB7Ciau0a9jN
         cp+Bv5+SAa/pbUM9tVqQqMbCkqSR2+SK4Xb/mZnHPKc+TdTwDUnLvdLXIB9/7H3LTBmc
         I/ow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613945; x=1798218745; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=u2IRyRb3884xkzK4F4Ac9NLLRyq6VmmuZ1SDvY2jjHVz0hmoDCR/Qhssf76d95aaSE
         99QFutiM5OmIO60+gl+tQ6aniEOYz8JYe4/LhEWs5qBSYYIcHfZUG7ZGMs94tOMHKoAd
         PA+Xnop5pNOrbuJhJP1vvheysXT4a2vXtyMCguUHT54zcohTYvIJjITCC4Wt7/FaiOKe
         ioMgY0G9bZEkhfgPTcC+yZ3ObQnxKzAA47rbbZkO0AoPCJMdNaoo9GTUmEMUQM2QrAib
         fRseTdjFnj3wwWqfiGsbCZPdy6xOWvnLaIAM5J1HT9JlGIG/ulleW08VtGA+fFmzLFhw
         P6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613945; x=1798218745;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=mmucKAFIYZ7xH4uPzUJN2y2CZftIq2BuEE11E60cWDNKYnpkerkMtNl8Ic/r9Vnm4x
         fZYbKcWVQCOrGnWkLkD/FCgwT8C4inavpM1z6qRR9UUzy87H9kF09TKEM/ys8SRBv0Mv
         7pK4XytSc8Nh7QHWrdeDlXEG03TAv6OWjxlHdv80w/4+T62079Wa2UsVUvtOuWPoCST8
         a1Gutt73+8sRKFGlBA3VrPtvNEA+VSdm4/Xe04ccC1iXtDaN9kpssvD15clKBqgQ6MFm
         zYFCKtTrd/nLawSbdvwyOdroXhInEQHBJJNASNKjn8tVyzE4zD75Fp4f9XltK0eN0VvT
         Lt4g==
X-Forwarded-Encrypted: i=1; AL+hErH5fK5Y9VGFyuo8kKGn6X221eLkRrR82ZBuWx9jLweei4TQPlISwY43zAraiTtQaM7jn5Q1ZQZ4IA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGLCDW+QotqzlDwVnce+WJuTEGLO9OqXTssaKc9qxrR0gVbIEmM
	WPrej65uQJaH857R0GnvTB5OFUHVtwBsZS5730vZbv1HXh79gy/qHx8tehzV84Sz227prq5Ka/R
	FXm4KEzb0jXxwFX+sBqOMrE1V3/G6UYE=
X-Gm-Gg: AZFdTZdIYN8obpeRK+4zV02jHNjp62uOUJ/kzxuAC0hniYFInRrd3kF7aa9trC0+aca
	LGh44RmDoN7ZADXGrN3bTLnLSKGNNKfPdsc922vHu+5r7rKIAE/xz0ufwVmwqmkxCndxeWrT6GD
	vDLjDi/iAVvepglzB0o1+h4SvMAAPuZ704U4yal5yaPMjJqcOMst8+BTSVLeeSSoUerI+pNqoc3
	IwekV/dLLfu5UGdU47vtPql0VuomMI8ecwfOf4iar/qIU2iRy8QOum1iJ/97wf2gGqUkMfuHjYZ
	uVqLApYBy0pAGZ7mTY2uR8FRGYhmk8A4CbZzwnaq0ST0/6B5YcxBcyVCt9khBOYvKW6jAdXl2uc
	8ct6BIwKALy8YzNelSrqNvc4PxvN9yQF10rZGdRMMvTJniZxvAOqNlKbg7ccpjWWB/TbLr7qPP6
	/YYfervmv0agwgAucIbylGO0dfcnST8KU4
X-Received: by 2002:a05:6512:ba1:b0:5c3:8fd0:4b08 with SMTP id
 2adb3069b0e04-5c55ad8cfb2mr1523714e87.53.1797613944456; Fri, 18 Dec 2026
 09:12:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 09:12:23 -0800
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: pengshun2007@gmail.com
Date: Fri, 18 Dec 2026 09:12:23 -0800
X-Gm-Features: Aa3M54ryvfS2ZUvmydNns-r_6YbSAOKuxxcFAhszYWt_g1Bm1TDg6Fdq-_7nhxc
Message-ID: <CAAYdFTec8kG5MPD_MsJbkQECGLb8Pc8HqJXptNT3g1jHCMxi_g@mail.gmail.com>
Subject: Re: [PATCH can-next v2 0/4] Add support for the SpacemiT K1 CAN0 controller
To: Liu Changjie <liucj1228@outlook.com>
Cc: mkl@pengutronix.de, mailhol@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, dlan@kernel.org, 
	frederic.mahe@cirad.fr
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks for the K1 series! I tried the FlexCAN driver from Marc's
flexcan-spacemit branch (3e4f6134a287) on a K3 BS01DCMA. It built
unchanged against the vendor 6.18.3 kernel. All five AP controllers
passed internal loopback tests with Classical CAN and CAN FD, with
and without BRS. I don't have access to an external bus.

I've drafted the K3 binding and DTS patches using spacemit,k1-flexcan
as a fallback. Is anyone else working on this? I'd like to send the
patches once I finish testing.

One thing I couldn't find in the K3 manual is what INT1 does. It lists
both INT0 and INT1 for each controller, but the BSP only uses INT0.
Do you know which events go to INT1, or where that's documented?

Thanks,
Peng Shun

I used Codex to help with testing and patch preparation.

K1 series:
https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
