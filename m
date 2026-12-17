Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493823;
	b=fxG7J8r4PwiyT6zH0UtL1EGwWFSxRU5hdZ3r3kKvui3Ag1kbQmQUNNSIre+li0XXsxIv
	 TqhOjr25OsaN1dCDnFuJvmFPp4hCtiKbYLJRXaNf5ujJY5DPn120lRYrIxhoskYVawdyY
	 MZphWdSq/4GJALNhiQerEatxjb1YeMdd3c73Qe2b/Mk3mcYOKEmbjAxpAUyvONSVwr1SA
	 mFhpql9u/HXCkHrNIPxC0p+IkyiOhl/HWS03uhLV4Lk/ZznMg0pe5UFkFJ3c3RVu5OsNF
	 aKOkuTRrdSqzTXXcbHALMRNENFFaeWaLe3PGvzCA+vaQet9HVH8WqjVq7ChH0aiwyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
	b=hIaCyQ9yiovUBjSCCICl5lX6z3zlQxApdxNetm02zCFaUALLkkuLWwnUKWjbhmcpjKF1
	 V2AxcZrf0pOjLROU9sPrK8hxyrr78JLAjHoUeq/HYubF18zsVfIZo73C7BVaWbqGEfrG7
	 eBlxYeD5KL+8HfKcliZ7lf4seigrzOhN8SujXQMX/6EyL9nSfOMATzFmW/DEMVU4uCsbk
	 gm1bOf+hDyMES84Ov6ECTVnxXHg0YgcZkXa0HOA86bxmhb4N+V0ANBn6UoCX9ntt1Ddnv
	 Ac/ktK9DhcN5oi5SNC3iyq57wVMyFtVHD6PXJ+aHu0/JrGOSyaMOBvEKY+FO4kCpUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="h/rxhPlN";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBB3606A32D
	for <spacemit@lists.linux.dev>; Thu, 17 Dec 2026 07:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h/rxhPlN
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e647b688a3so554917b3a.0
        for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 23:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797493822; x=1798098622; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
        b=h/rxhPlNxErziiZDNiFzyY88dF1lIb60+FkkIBEYH1aVZnEMHBo/Kx++jrmannHC1R
         eppdjFFfm5MfQoqe5F+GkjPVOZifND7w6N8UJx20iQPGQYwstXA+UN6O11xULCVz20dG
         0qhuQ/dSNRfwR41q3tTD4GnlAymZWhU9s46bEkfaXMl4EUk2E7aIl5PUWZ0UsMl4IKg7
         WznBP4o8oKhhnHLgTtmismU4MQhc7acCIwLVjOH7nvKhbmARavWNwPNtrMoRnkQacsXD
         Xu+BJdJ7yMk80vdCEsUXtFFJTRsoYSk6wkFpETXurN88E1gtHHG3e2Mw/4avqxQIWPMX
         3KlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493822; x=1798098622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
        b=e09GN734EzVv9ib3EFikc7haWLZNRYp//aMrLdd7LUh6zEeJusNRVBBxE7wZHoEvAN
         28qWd77PmHUe8QcgtW2/ku+0o0UIUX02HJWtIK71ZSeVeOUo6jxRBD8togHDUUQyPZ8S
         d2sRLTdpkfH3ZSrbn3ZfsLXuL5KABLtDC9RHtMyAEjPrQ9YJCQfW5zDNEPseEOgmKtEH
         ayflDel+hRZckdVax4efad/04IDW46beibdIvMgmggv656R+zk7bNA0kW0dg4AzQeXUW
         bqNovrFmC+6/YRyoyjsJMgi3Z/+gVX1cRjjoJ59oOuczfqiCCKydIQfXyuHJDLz1xwno
         4wQg==
X-Forwarded-Encrypted: i=1; AL+hErEvmtZY9Sml1qoy82H6UE+qN77PQB+rPybKMbAkQsjzjc/3nuG0H8byY4UvUGNBw4cjc5/ZFG0ang==@lists.linux.dev
X-Gm-Message-State: AB4q+uGUE7DOp4f4K6ljjWONvcYNG8UKxi64fT2XL29dVJOe/acjG8fM
	MJK47inQrscQyNL7nERU1U7j3CMiM5GxAlRwMNivIjyQsMxJAiOjXjKYBbXhm0UISE8=
X-Gm-Gg: AZFdTZe26L36xPJSL1gYonYd6oH3iXddl5SwaGmZtpw2ywJiH5fggcS6XaK5zDnERvx
	DlRhOSLzIO98irI/dCTLkOdmpwbdq/2egRrIf2HVCdN4n7vjr0TCtHQDCW6Xxb+hX5A2/0ZciVg
	ZbsWI+8S5wnZ+ubjD14J08X3JzL1EoDfYS3yApIdbgWXnJNn365v22QT/IOAIA3acJD7shK1mkX
	aSzjqa1U27EyOBmrTTX0zyIo7MidSEvlWv3jiSKDu+U0dXGOskpMVb2/KEM70ZMKiBM8/tMJkod
	Mda7wyA96bXfxP5vBCA0aK7nShXOEX7a6PP84+kESMjVO4uiQJEbgkDnevvdW3sTJTDcyiH7/MK
	Vx5DoaVer3u6PHXzMzYTJ0OhyXqXQNpsUYc7kRkJnUFbPv197EOKPNuSroQQOSkCErSXvM6I71l
	9SdauOsL925lNB6v1iNndUK6+YeKmBV62TS5UTA4HY6fa/SzbWkH8ZYEyVMFyll3PC0PZDks4L7
	bfPNurmfs8xIw9mKb1gAz2e4MPN35yAL9HWtzBS/jUXXisq07cpSUgXUQ5SNaM+X9F+YBWZ0lBJ
	ZxLP+reL5S5+sS/zB7imHzDyKMe6lPO1Qd2w1TX97XjI5J4wBSw=
X-Received: by 2002:a17:90b:3e8a:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b97000705dmr541120a91.14.1797493822211;
        Wed, 16 Dec 2026 23:50:22 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm5137648a91.3.2026.12.16.23.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:50:21 -0800 (PST)
Date: Thu, 17 Dec 2026 13:20:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>,
	Natanael Copa <ncopa@alpinelinux.org>
Cc: Yixun Lan <dlan@kernel.org>, Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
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
In-Reply-To: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>

+Natanael,

On 16-12-26, 12:08, Shuwei Wu wrote:
> Hi Yixun,
> 
> Thanks for the feedback.
> 
> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> > Hi Shuwei,
> >
> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> >> Add a sync_initial_opp flag for platforms where multiple policies
> >
> > I'm just wondering if introducing the flag is really necessary?
> 
> As Viresh suggested earlier [1], I use the flag simply limited the
> change to K1, the only platform where multiple policies share
> a regulator.
> 
> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t

I was expecting Natanael to come up with a solution this problem as a
V2 of his earlier patch. Do both of you work for the same organization
? Natanael, are you also looking to send a proposal for this or want
Shuwei to go ahead instead ?

-- 
viresh
