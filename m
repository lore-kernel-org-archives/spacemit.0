Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832074;
	b=MrkVT2saJeCeTuclHoy5e41zcPmPuSJ3yQYXn2jmyqBOUE1aFrsCsnm1zhY7CrLe0X8r
	 vlNjZzcnlteT/ggpEFGQoPqqZTEo5QBRyEaye4vjAEzU01e8oN0fs8ns4WQxs0R6lAslK
	 dtEENnrFHYEZJRgPuH+LkUt8+cw+CEulOcl/dzGyGaARn20AOY85R0f3r+6i4ctC7sn6Z
	 RRZ9fcg86K7RTtUyA6AyjT/BNPxaksIu17DFQXAv4S0YauxoMu6cZOvrA2xi10FYHMYax
	 wiKCRjCY8lTc35icMwyEMYJ+CL1v6CKAEmAuheVgj2QH71Dx5CQlXVZjiAOQd16yr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832074;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=iaPjD6Jvnh9rv4q7uSF/f/Rtn8UJTKu2pWXZNdDhb8F8EwyVohyQlXvQjfl5lCiGHWlk
	 a7rJX6vSlKlfsW6IQbfojdJOA3LoZ8wZTDWE5F6316ExGiLvVw62taSgXN9nvBhHbiT4i
	 sZEKTYEMr4IH4t8bYVeV8ncl8dRhbFORxvtfHxkAdmN4jIpLFH5FIHVl95h6lLe8NfALH
	 AFTGIHQ8wx4YbkUZIpFdPTxYO0MXnol3HcYSyvyGZYiY+ihF+GS/fqhJmtNCoZws6tnTk
	 2ln1tUH+rPalCRTKm+JXZllTdy6R4mywt5bC/PoDmlNRN+3I/xTP1tOmw8CwjL4ITHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zl1xpQCl;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F99A606A31D
	for <spacemit@lists.linux.dev>; Wed,  9 Dec 2026 16:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F99A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zl1xpQCl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796832073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=Zl1xpQCl7qeoUbVrvWK8KMAYm7JOTVcVLqLX5OewnIV9j8O5FjN1uYYSPICNs010DSTR2V
	DdsgtbWwjvjSXkcFpi0nQYI7uQgNBFMeL4JbJPrJHlHrWovOqrBNFFxANNbvpl2GIAUaNr
	h4ok08LtL8banQBCpE+TKducUjOonk0=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-281-WgUI0coDNcSaiDT6QgkQ9g-1; Wed, 9 Dec 2026 16:01:11 +0000
X-MC-Unique: WgUI0coDNcSaiDT6QgkQ9g-1
X-Mimecast-MFC-AGG-ID: WgUI0coDNcSaiDT6QgkQ9g_1796832070
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso5276905e9.2
        for <spacemit@lists.linux.dev>; Wed, 09 Dec 2026 08:01:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832070; x=1797436870;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
        b=fuhUWEOTDJGrRBCQ3w9REp5p5INgZHN2ImC4Rmz3iLlIcNamW0PutM8HaH4/boAtnH
         VajHvFOiaNYzfFdGCJzQS1RuUGUBn+7CI6zpbh3pE9NU3SVNs2uiuaZZeI5/FtxRkIgI
         q7EBorndEP04jgs30WIiR6ZZsgxxLgEPCivvvy5jE/1BTaLvffYwT0tfKgyxJiuphVwG
         i+1XhBf+dLRIoBdntwCPUu1C2O/vu/cc+M4FoK89SdmbZn8Ek1xShQMwtiLMoBM3k8ck
         QsVUbqXDDh1seXJiVIh2FEN0NqB3T1N/h258YbnjdHC9ULSZC1d3REgO+46TC7c8K3Yw
         leaQ==
X-Forwarded-Encrypted: i=1; AL+hErEKZNlnq/jsaFJjimYwq9W+v5aHvfiNEpCrDNcjqBP9xGl7JaSQ+4xOpRgeBhVD19D4WQIUxi6jLw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+xYsTczXX4gKXd4BMFiBdfFYtE45LpBa3PoRV6B5ScQwL5GCG5
	ENplJoUj9lsJRQhPIEcz6GY4lOLgWtC8Y7LFcS+tX9BEVeH+OenzU0AqwI+ADM+ezwm2y3Qc0iH
	+ALTrNNjUEAsdS498PhAKVh5pat3l1+D8YynW86sbTInZm+X2mUeXyzcI9bmC
X-Gm-Gg: AZFdTZf8neExRFD+Fkui1vjRc1QHg73pJUlwJRYHcgAfaI/+PJ+kz7aqA2fil7PshCN
	4ytYC8YCp+80e6IybJFwBME7+TsNU60i7q9QgttDraTmabQjNHFLURdPjppXp3lNcjEfM90j2RI
	d4+IDzZ7XanCBu2pF62O9AQkZtEJtyrSUMMaRIIohyMyEvjx4zPN42l1pqTq2gINx9ntrTjB6iI
	uv1rqM29FYMbn3SVbjmTAS6TmrndcsmwxrUn8FWNrRFMgE+7/1ej8yWXb3eraT4+IGjPOffIirY
	w3rqNYTHmI/anYDAO/44kmw3IbLR5Uw5NwCcVNP1iFyZplbj1YtUofMdlHWKafL/Z1S47ubp9a9
	lKYlsQvc8L0wKSev/PdQVl3AJZv69Le9SB/UqNh+mFELLLI1/bY3xEnFlE/ytooiWRU+y8C/IJn
	wimRhe2TGHd/tYTvEpmTbtJBxZqwRSvdxFg0lYHOKLDjx6PgTrLwA6aJAaet/QLIs7/qgUSZAq3
	T7femEtU5yJWuXZj40dx337OyPlC8gAlP0U2WdCU1UumwEWUrDikGM=
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256745e9.10.1796832069748;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256145e9.10.1796832069194;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f187870sm52004375e9.4.2026.12.09.08.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:01:08 -0800 (PST)
Message-ID: <2eba6cf9-7f5d-4ca7-9ce6-f00fff9477b7@redhat.com>
Date: Wed, 9 Dec 2026 17:01:06 +0100
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
To: Yixun Lan <dlan@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Trevor Gamblin <tgamblin@baylibre.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>,
 Long Wan <long.wan@linux.spacemit.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 Iker Pedrosa <ikerpedrosam@gmail.com>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PCYGFzLBpai8HUGZWLqSlDgEZwkIYqrxmmjwa3YD3ps_1796832070
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:54, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
