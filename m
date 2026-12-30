Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633421;
	b=JL5aP9HZtFkX6Pvb3SigsrDQrU8ZBHzEmtHMHD37F1IObYzyhViG5XTfCV5llkLrfd1m
	 IWuVrLwJfUbJ8/NpJG7lwI/fxUiCbFgM8fiKTity3y1R31ZECGnd+w6+slHu/a6unzgve
	 4/rpQdhe7r1yPTPDaY1bZDZJTZy+GfR+tMvGXXWJaYomLyANwl/akRvPgt14M0f4DPCGM
	 E8LCM43DNEVg6H6STh/hYv718xZaueaMMuF+chjl9ZPDkUZD6UAKGcAJtSITtetDZNve2
	 FAMTfQbyZ85WhtmEUqrxS9GUMvvfyk21eraY3XydTnBA1Zx2Zga8jlYV6hsJPR6WOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633421;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=BJ6dfFV2/CINjK/zNqMhV5c2xNMcJnOOqX2ORPpvUu4=;
	b=0vY/Jz9FBLpsGGjzVbbJUeizX7Nllz94RCf5aeT6OyMfXIpszXhSP+Lwsjjh/i9gYv0W
	 TXDI+SKDaSCiJ2w25pT4wUw5QEk56qW5tGC1I5F8zliirwXYY2T3pRyGGvBLd4WrM44Ro
	 AUsrp0y/srsN7GZkNV+E3Av8IUiHGxU9ezbm5DTKE5IlwumJdCPPje4YSEd0NYFiVyEmD
	 MRqprfWk3k2ELgSA/19Ke3wV0yYksizVtvoluZ6IMCyf0ZRawf2zlkpqbLCLgwYnu/ndY
	 84ezv8wdtG0gXrd8fmsgY8s74wZ2zyuSOAL3yjifdBDaOXS7XV5PtLOyuRr7tDdnEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cENE+WTN;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46182606A335
	for <spacemit@lists.linux.dev>; Wed, 30 Dec 2026 12:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46182606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cENE+WTN
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jzq475y0SzKqXm;
	Wed, 30 Dec 2026 13:23:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798633416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BJ6dfFV2/CINjK/zNqMhV5c2xNMcJnOOqX2ORPpvUu4=;
	b=cENE+WTNsKkiGoSkMLbAKbowo7o9a9geSc0tvqDkWLFA1GgSiv+Q/KrOwP4Vaw2mRiWn5C
	WaNW3REglryyk2JY0aAckkF0vNfMQM0wIiaU+ayjfCmC/1WL+/6NTj1ive9Fxm2ksNreA/
	SgIA7N7k/283reF1C+klGtPq8GRZQvaPJiivwPSsqXJR8xgC7V0iehNGBHXdc4KuISq9TE
	LR5/sDpG6ilW22NxkSH4lvBs95mSVDrv8ztGe1QJcNSfKpCACUp3uMUKG6sNSYMbj/xrgU
	yBJPE1cMpSgCWOkXgRA393+aNg/gEdnKOaeJwvp86BMjIQbrKZ7zMAihTdLRfg==
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 20:23:24 +0800
Message-Id: <DNY2BV9CPCCT.24M64IRPUTCAP@mailbox.org>
Cc: "Yixun Lan" <dlan@kernel.org>, "Viresh Kumar" <vireshk@kernel.org>,
 "Nishanth Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, "Aurelien Jarno"
 <aurelien@aurel32.net>, <linux-pm@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Viresh Kumar" <viresh.kumar@linaro.org>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Natanael Copa" <ncopa@alpinelinux.org>
X-Mailer: aerc 0.21.0
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
 <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
In-Reply-To: <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
X-MBO-RS-ID: ba8f8274f507be7d276
X-MBO-RS-META: dkp7ytdp7akgsqidkawge7ypqzq8ipes

Hi Viresh, Natanael,

On Thu Dec 17, 2026 at 3:50 PM CST, Viresh Kumar wrote:
> +Natanael,
>
> On 16-12-26, 12:08, Shuwei Wu wrote:
>> Hi Yixun,
>>=20
>> Thanks for the feedback.
>>=20
>> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
>> > Hi Shuwei,
>> >
>> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
>> >> Add a sync_initial_opp flag for platforms where multiple policies
>> >
>> > I'm just wondering if introducing the flag is really necessary?
>>=20
>> As Viresh suggested earlier [1], I use the flag simply limited the
>> change to K1, the only platform where multiple policies share
>> a regulator.
>>=20
>> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t
>
> I was expecting Natanael to come up with a solution this problem as a
> V2 of his earlier patch. Do both of you work for the same organization
> ? Natanael, are you also looking to send a proposal for this or want
> Shuwei to go ahead instead ?

No, we don't work for the same organization.

Sorry, I didn't mean to step on your toes, Natanael.

If you're planning to send a v2, I'm happy to wait and help test it on K1.

--=20
Best regards,
Shuwei Wu
