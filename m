Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584592;
	b=Op7AJyVesLYw9zzD/OgCUCObWNsYChFdgUebv4X5kvQj7hwPQM86j1hTgMrdFfYyJnIs
	 28EAMRL518uErMp1hFkg1lQUajiiH5DF8jhTwPe3v2aBMMaTRXZ9L97+gxZsNkvCisPOk
	 w85oyNZVMqOD5Mw7WMECHghwihchTMFGg/ZBDYw9w4Bne1JYekUt7/ltDehrDHvq1vvtz
	 pBZcpvzR8o1sPUQzrlHzNtfslV2N0ggGPk+7rqa+2QnYJ//Df7ty0GfKAvdd1pIuFOksc
	 tR7y1jwu5xXH6Dgdy5VpKrIMKbc/YuBD+Z6x6wAMXJBB+C6kzvhPn5UAtGnepT5t9+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584592;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=rws3NmXTTzliMgXwnzMly0wQbsHVCyKTXE36ZBL9wFA4FYbBw9bCz1oNj9MEDra5ayaX
	 myL5Jh0wO8vCmHaFY/e1L8xUXqGOVDV6Ih4Pl0OS695pVJrZ3igBRZ1BMVkp0K6KENdy+
	 Q+PpO9cQN8vY5pGfg9YGnhMFmoaLbGUoSxYQZPJNUhdm7p3goklbOWr60tyVwLRySswT5
	 Wt9i1a/v5xIE6/Us1rMNdPPwFnkEPLhtAKIv9mydmyrEed6faYit/WlxELDVkvcccBH5C
	 Kt6FRX+kNxcfveVh7sOyug8ac2hfFuazaM0Fr1lUF4SIh8mn2r4w+AtnBTKHM7XLwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b3NP3cm5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C076E606A32F
	for <spacemit@lists.linux.dev>; Fri, 18 Dec 2026 09:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C076E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b3NP3cm5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797584590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=b3NP3cm5Td/KT517oPWmj4bAgHWtTY0NnfngAO039zF7Qc92pGjArsBbpFfcMLOy2J72Z6
	J8AAyb8O711LQ2uwUlsOtRZggxu2XXEv9EK9Nije9tG1G9CAuaVi3cf0cPaPSfKg+GXaVJ
	RHUM2yaTFdyFxUr/TzuDK5uQcq4Jsso=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-154-9fVf0xSaMvyO9V6GPABXLg-1; Fri, 18 Dec 2026 09:03:08 +0000
X-MC-Unique: 9fVf0xSaMvyO9V6GPABXLg-1
X-Mimecast-MFC-AGG-ID: 9fVf0xSaMvyO9V6GPABXLg_1797584587
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-490c1867460so1082259f8f.2
        for <spacemit@lists.linux.dev>; Fri, 18 Dec 2026 01:03:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584587; x=1798189387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=MXoeYrB+d2StYfCmyUFSZ35D53BHjE8uCeGNK1DO1+UV7qna00cZG3veGMYTL7Llld
         V52tvKnw3GpOSqcMxArSTzevoPsyNU4HJ6/KXetSYiFx4//HMIjQKN3sLi4R9w7uf0zZ
         EuuTJ2BTttmK78z98GVnpZQiVMBOHI8M/Wg+pKAFYHFxcp43HvBw+IRQkKiN462lvetd
         YRcSs0NE0hh4mkMN0CvZdBOw/9+qxJOCwEJVL0BzlJQ+Ovt5eR+YvGqC0AUs6jGD9rJ6
         j/wnToTEmqDZ4eZ3T/mz3fs+40yvpvy7d3XCXsRuSXwUAHd+XeFje+gYDXJqcg4VXsSC
         1f9Q==
X-Forwarded-Encrypted: i=1; AL+hErEpTpUiJJKL+VijVdZW4pEiFxwmBLvIFTZmXMquc2YlFRYI+ErBDEWoBa0X6+CbqYCeQ+GYNlxahA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqbJbuFXUKh2KOVxDOHsH+o/H8LCST8f+vtVBp9RcWLuoaERHa
	VecwI3PtYrdTYrfJkC74/pWOA6qKZgsyjCCTHyPOF/w81Zr7BRgh0VgSY3UaK8RL7uAlJ+HxlpM
	XffMKlMUmDNh7jtXHimjASY7G7ezIXgzoeBCGfnx9Go3yDBNQn8mk/xg+FdTS
X-Gm-Gg: AZFdTZeqJ7Rk96V6w+F1MyjyGHiJLdnpRdDIQGmBvl9Ji8XRbllfi69bqU0wd8xxYKh
	RxqDzp/GEo1UpgJM8wLUCD/btxTMIiqfvYHb+3TVF/oPPtc2HZc4nYwC4dkk9yEZ49nQGAdiCWc
	yPkZMGGGXQ2KYourqHCCrZOGZRz6ufsifVM3pKUO9TUav10ozlu3ngyG2WBdxXSkrUNiYyX62D4
	KeMOt7uYI4Txg5qAJFVgW1BsRuDuabL3RbYAEyZnZ/2MQHz2BvI60Qkz9oxtva1Fmf1xs2vZqyw
	yA1E5vTsiJxVGIDrvzF9CyhOT7petzWF4Gx1iw9Im9FJJq03XBM+95pXXhrArmjFp99ktxLNZvA
	jMES2cMSiOOZkukfgV/rJmCwf2xaDqwYGsoGuSBTiPRQL3rxbnMo+dYdeBtuJm01Ot38yWFAHkF
	1FajBy51hOOhvRSnoy0hp7Bw/j/8hTRUGWGtU/EpD9SIPl9x1zIoRWipmHgfHCLi5YR59Zey5Vv
	qBIQqQbBvxk6eG3vgi10wfNJS5tkfP0G8ZgY8U4pzbODMInGp3kDzj6GIDKGlGQzQ==
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016798f8f.55.1797584587029;
        Fri, 18 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016735f8f.55.1797584586570;
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19571686f8f.19.2026.12.18.01.03.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
Date: Fri, 18 Dec 2026 10:03:03 +0100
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
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com,
 lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, me@ziyao.cc, linux.amoon@gmail.com,
 shuwei.wu@mailbox.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eFF1tD8qAR6fkKW8C-ARMqk6gfwII4OaoXZ2aP3OSo0_1797584587
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 16/12/26 17:59, Jiayu Du wrote:
> SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> calibration. With bit 26 clear, TSEN reports temperature. Setting
> bit 26 selects an internal voltage for debugging.
> 
> On my COM260, bit 25 was already set and bit 26 was clear at probe.
> For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> TSEN. There's no need to toggle them afterwards.
> 
> Would you mind repeating the load test when I post v1?

Happy to repeat the load test on the Pico-ITX once v1 is posted.

One question for v1 or for the SpacemiT thread: does auto-zero need a
settling time after being enabled before the first DATA read is valid?
Is the 1-2 ms channel-settle window enough to cover a full
calibration cycle?

-- 
Best regards,
Iker Pedrosa
