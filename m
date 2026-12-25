Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174753;
	b=eSU6LVU0h4wgApbHYBuONn6VG7WZ8t1oSWdQkZsbT8pO/pZ5oP0JkIv15SMiPq039Qi5
	 z0IF1J9yYw/564lYJVhfgkmXw0E2FTUoYDj9oiqIHnwzwALSEDjVh8WQpvgpA1ZaPfZl+
	 7D2G+ve3B61h2UuE0mQXX6nZLJcqw6zTzv5feb5H5EjbV2rWR1M3hh1oWcNMJfnPyh4UI
	 X8yHUerCOSbGOVXKT2pV059ryj7n7sAEfs3eBHPJ/qiEGqE6F7YMTtbs8ccZ1Dn5k+7Ry
	 NFehd3Ziu7zX6pwR4clu1rp5xArprXWtcM7AK3Kn0sdhGwfPNObXgBkpoyDxynoN2Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
	b=l202m/4/yVJ61B6uSzEX2EscSxpCwOQdUeYexH/yVvE8KCAOQ8FE6I4MpmVHxMVyVr1k
	 x9gWQcxfQprySQnYKHIBXTz1PCZgQl9MB1WIz6C150ZgMpfwXoKYQL9//6qFgy8afmlrW
	 c+CM6KN3dnwZ+9WvJY/LVMh4047I2XZ4CjKFIkvv7QyMG3A2NFhQu+Z1+VeoqJNyNC0X1
	 7Bp3H+0iuGBJNmfQ0hGN5YG6IvuqDZM5X5Op+LON03g29vc0ZfZMTeY3eLI3DljMUr7m+
	 q3qA8W2EqUWGY2koJs4QR+SO4vk+YhGJ36H69vFMmRBEn77MVhKBNSsu7DQWWMTuKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKuDTCZw;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D265A606A31F
	for <spacemit@lists.linux.dev>; Fri, 25 Dec 2026 04:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D265A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKuDTCZw
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so2789986c88.1
        for <spacemit@lists.linux.dev>; Thu, 24 Dec 2026 20:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798174752; x=1798779552; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=DKuDTCZwrUyiZ0aS2qmQ4sZ0zxLxTELNJOFXdIsNxeZ90uCNsqfjtJnGuHCANuV70Z
         ZyndpAAzDb7dSz1z6a0q/ssj8ccJRBDsi0ddYo4E8QZGZhRtI5GtwQf4tOCGc7oRrqgM
         SPCW0WIbpzzJlgpJnmnQTa6zb3TqgS2TU/cTs+yArU57kfrbXB8VJw/Pg5VON5zhvAeW
         ZnXqTzs3NH7ptS8BGrCHohKI/CNE7LdPjaG+5CScj3P4mw0pkRwwCQ1XgF6zKuOEKdr2
         9VwBIVz0ZLcq+D/ivdxPdZhgP9P63L6hAcTm68GHPWlWcW7bEj2lrAcmflcyIPU8yZC7
         nUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174752; x=1798779552;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=1EV/2/mxcLmnnTL4b16h1MeNsmjGRKxGUnM/ERkBr250LmibBe1Gjp5XwyStb80urH
         ZNj8QgLjpnsoT1UmOdpRmWFQRsUmqLY6PhFWkuWXAFH1JT8QK+U5DLRz3PlPbazCRDag
         6W6GCU1lCFm+iCI3g0rvyLF3LJ85r0iDvFy5q/ztIOQ1WdBzDQttHT+G2GyOBkWaxL+S
         zTyroAoHH4zof9sLjxUyUIAAy0sx+KhkyCWTfJ8IyzCzYrXwky/Aq6DjzZYENBgBnk5U
         wkOogFtof5mqfcyrFtVZrPKR0yKZuFL58j1KXhqW8s5hIXeqd4i4BCsrktpwLr/sPZdk
         Iqog==
X-Forwarded-Encrypted: i=1; AL+hErEiT+vlP7nfFgEXKlXAB5Y7kmhPBno52wupaM8ARfCj7MnFb47zrVVNpZRqgJrzSWk6A3z8IOOEuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE09NccTlkCY9baBrqX2O6gvtXDNQtIDQMAqiZqQoECCg7nGwV9
	GCFpUNduaUMYJzMC3OLoVPafIafJcdcM/dw5lJXf18xSX3C8SgE4lwT/
X-Gm-Gg: AZFdTZf4KNRBdz6UwQAN9kp57T/DMIV2fA8A3dgvmJEQkP8NYgYNFpWB2u1PIml4JJX
	uW9lOwd2V0XOGe4u+FkamUFfnPszT7/VIjXYJYMuPUFPVUAlyTfXyex11V37rnLIRT3qno3Ndpm
	DacPY6G1UiWxLLVui2x1yVUO++aLsvtJcMnyCdZzk7JF+ZqsANzCU8kFKQ5OsdsJSx5xobQq0Nf
	C+0klmKAbaCV7YbMBVLzqy7qmr/koT9J/bXFXvTimxzcAN69X9o3yE0VV3VTFsDqp4dOA/KQQdO
	/8GHVC2PD3k9wiQNr2T7xWEZ8R3QiOAbrlpxz3VOY1rSZlNFC4aD0LltvueADsS6dY2asoSFWtP
	axnWOnAErsJTsY5fKnTnX24mjmYW1hj8nDABkHZuba4a1zBJFdc8quIYlKiFpTS0fAaQKJ85m5q
	6NDKScRxvmm4Kof8FZjORb9InuvAG2wESn+2kERAG4Zjc82PW+Dtad4I/+juQfjRv1TTanRe09D
	o8XpUpd4eDRlauevX3tqVJ9pPxk+1xknNKuwKQ14T1TyWyr9i5YTtAAkEBL+e+rRALIxMqzwrlH
	RksgXiYXlWbXe/Mt2MqV/Y92pmF2pGwCviRTRJC0UXfBKLQ=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr9956281c88.9.1798174751771;
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm53458229c88.9.2026.12.24.20.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Date: Fri, 25 Dec 2026 12:58:48 +0800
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
Message-ID: <c2vjogifvaetctng2zdoshorvqha3gkcb6lydme32gm3xtnxxf@asnbtmien6kb>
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

I heard back from SpacemiT. The temperature reading is updated
approximately every 100 us in the worst case. After switching
channels, a delay of at least 100 us is required, regardless of
whether auto-zero is enabled. They recommend keeping the 1 ms delay
to account for parasitic effects on the chip.

They also confirmed that disabling auto-zero can introduce a
temperature error of 3-5 degrees Celsius.

I'll keep auto-zero enabled and retain the existing 1-2 ms delay
in get_temp() for v1.

Best regards,
Jiayu Du

