Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757631;
	b=hVYwQ1+qsebkgXgulYN8v+p+rQ32XiE7dYhuKS3p+HuSlM1sLf3D3G5eVYZKp0CRyY3Q
	 H7yp7uPRMk9iM9Aq80d1umoNJerayhhN38iK3OoS9wmlprZS2JPXBA+dFQaYwTqFiE8IB
	 L3MaYvg5I+vQvV8yaydDg3L8KlIDBFyE/AB8tMENUJvd9Jb/aPzQsPf+5hoSq4EXVPT64
	 MsxLQj0moicncmVWYCNys1axOzubmRtBuQrk3hdvKktS/CYpqM0pYoOaEqD9b/Rs/niru
	 80Dov7Bh7ZXPprJF/2slmKxG9aaXSF1vzgBzJSfvMvQnXExLT+Gw60zPNF/ekdlytuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
	b=08b+pPPRE+2VQdvptLG7YK/cl5AxZgGZrE1KYikFc3+gEhrvxia5hUzaC5BYMYK0US0D
	 NorINmuHZsxYL8N5GkfJouUzAttJDkS3DLxkT6MOzcMg+Wm6+h2PA9r6kv7R3OQdidfa5
	 gUS+Mx1/m4sG4YquIsWpO8UG3+vTQ32SCZQioAK6QKxV81i+AjHt9cHdxBJAzT0TiwsWo
	 Hy/C0kWaMfm7lwgxDH0rjmzL4O3a6wc03j5fY2mg5naqVxpH4K5LMIwKw9DE4ji7bpVUr
	 jyS7SuYoWU4H+3OMkt6mhUo9INLSvb02ElBs4W4H7PqTRuopGfzxsa400BRJH0D5KnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPjxQxJx;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B522606A325
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 09:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B522606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPjxQxJx
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a43c0b706so5511027eec.0
        for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 01:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757631; x=1798362431; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=aPjxQxJxlpI2yBI+z53vjwKsiyOEH90FeBNq0psXgFWe3e/m1QFteYBX+4/gRKJNKZ
         dATExad8lthnBGIuW/LQ50Q55kl/QXKGAtUlCat5SkYeH2SA+K9UQwstA73O3lFsenZ8
         SH5mACZ1xIfUi/SAaIumdxlg85P6TM3lomNuE/nCFoNijjDZmK4Qay3IFPhLduGHMJm8
         fMbiuDR05NbZ/EPFe1xTQFj1/P/UsAmbuK8PmaJnRVfWApj1QUX0Cbf22lyFHcbNXwa4
         l8KJysre+GOuD86hrZrJoRfg9d6IlHsFB9M17G5zclMWlCqMe0CwtMJqj2H/C/2EeglU
         Niyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757631; x=1798362431;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=A+UEgTPLslo1roO4dh4nhfDczLSGUbzPTtmK/iqLU6bBfHWxxzj13LTmH8lT2L447p
         rL+fgFWVSqFuBiSifweEpAge5wZFwCCbTa3tGfnaP5xF5DsOEzfGdCBRhiG2kXYZgWG9
         BKPY7mPXnTsm2JAXsgjLvWkd3wZqr+px7rBUwx1Qo8CDn3fSGUCmkNTO+Ulv7zxO7YLU
         nhNGDI+2AMiDTHaIvCM7mn6+ITW0ABp0MVuVBSCM/HxpfZldDcflo0Rx+fFQadwqKtCs
         u95sJjBGmQAdMNIdSBUXr8jHizxPrRlRodnnYPi2GYzKgJjpWMTOg0aSc6RLC3s1uJHH
         L7vA==
X-Forwarded-Encrypted: i=1; AL+hErElgf0nVgQuvWYPOxXakn01RtRuwKKMflKWGW2IYxXa8ek4HvxeBE0/uabelHgQxOCF3n99Nk4aZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGFOmOYaf5PVwJPFuX4A3UELw8QiQWBVfKOj6gmEdttHIEB3yg
	W581QVl4nDUHsXNTl5jzXPUS/MtqHvvt9jQC3MGeawuqS440086qNNfY
X-Gm-Gg: AZFdTZcihnwKqOzxcYo9hYQgxvww35otNgyiYb0nlj5bRniDWtAp0GDN1UFXy9HqukP
	Amv3yVTXlYwawUtQbAJhA2iuApm9X9vZ4IjLRhJdfQhxmbKCc9Nd8BXeNR2+fnVCRJ8ctuGmSkX
	h7xnj0GgldDCLb7MSRJ3W9xuTu3p/W9YhDGuTc6SS23sNOctSm+wORU/AT05RRW6HOe1BTZhsiX
	sZ0RM5F5aNxXz/SNqfwA4LBDBK3k6rw6qtKQIlTMWkJAQCA6bhqXwYnECWAlaSnnCTTOH7tZI6q
	oDHGED9htVCb5kAvnVI9lwdafbAJmxulNgta4wMEEVceU1h6FlVSVe8OYE/HXBWVQ++IU1+vKLw
	Bj0a158nikNYmKTB6DrU8CTTWCD4+iNPAhX/R27T0Is0QZh68KV8TAFIjY13hDgfzkrTiBXCNB9
	6myT/0mfIFPzvX9sjt8iq01z1yLgRcr8QGbIe9BSIFzPiFhqBcKEu2IODHjswP8ecZ2qqWC6iih
	mbBUd/KEwe4pQmXImpmTF+cKuMS9GSJlhz2RhGajSAYxD3fYAn6x9RtQs+YsSxshQnk+bYZoV4p
	ymIn7i7OLNtnms/waIPqpwVUAQczyRVevtx6GQcmkDQpZMw=
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr6498757eec.9.1797757630485;
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm12987779eec.0.2026.12.20.01.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Date: Sun, 20 Dec 2026 17:06:58 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <veoeubzircyuzsoccr6xmophe2buaoggmmqmrzbfmin2tjswg5@pviyyqsg3ffv>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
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
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>

Hi Iker,

Thanks for offering to rerun the load test!

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

The 1-2 ms delay in get_temp() is for channel settling. The driver
waits at least 1 ms after each write to SELECT, including the first
one after enabling TSEN. I couldn't find an auto-zero settling time
in the K3 manual, so I'm not sure whether that delay covers both.

The downstream K3 driver[1] sets CFG bit 25 and then clears it without
an explicit delay. In v1, I set bit 25 before enabling TSEN and leave
it set to keep auto-zero enabled.

Troy, is the 1 ms wait after selecting the first channel enough for
auto-zero to settle? If not, how long after enabling TSEN should we
wait before the first valid DATA read?

[1]: https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c

Best regards,
Jiayu Du

