Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122421;
	b=IOeUhtnwIh/qM5AxKMQ39koGrQLs4gki5+2EqmN3t47rtvenn4OhKDeqSPrl8rxEyNi5
	 TY1g8WHSjRu63JgLxyKOdimHnbUfiYD2cmkuJTFHIVQK/fTRFhdZorskNPzh0gL2V3l26
	 Lm3Y+cJzVmAOn2rHx12Seom6gNeQiWWxwx0uTDT4t6OZsNEngUNxQiM1PfvCAFKnb8TQb
	 Xn6HtLXQVnAylDnAog4ZJuNR1+v9eGu7Ol0f33OX1GUIAsMw+C0PEUwypRrwP7uXr15FE
	 uUdnkyB4TfrRrNqBlgkHhTKdeOpnORkpullcQKLJS61bKuS2Pw3wodR8v2GD0muLxWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
	b=MjODvLijsZbEshnOBqxXXGISUPG7fwGuYahoFSoFwp1vnUqrUhKgDPE3jwy8ieWwgZwW
	 RDWDt1NEX9vr+HZUZ+iywA3ugMJwAdrruFUFD7ZGDzI72U/PDsUBuAAuQeQodCTDxBJK6
	 GI7VxVz4gNL62Rz+N/NGfQLtQA4U+AQtSt+9lK8hVnht0bONFRUdgprTCVxsmVf6NzQnP
	 e6Z6BK0/AhOKl4pfqQXMhDXZZATCPnCR+DSgPxnMfjMARSLsHTJt9xbM9QB3QWQ/NBXwZ
	 CWiHQ2EmXIh9hMlqKxjxsIIoEhtlAEg5AubZaPvU24x2K1gl6k/q/r4EUZAwmpf6Q2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUMjZgeZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C94606A31A
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 10:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUMjZgeZ
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded697ba49so1780858a12.1
        for <spacemit@lists.linux.dev>; Tue, 01 Dec 2026 02:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122420; cv=none;
        d=google.com; s=arc-20260327;
        b=ShoCe6/90BQtylBPmqNzgDxrD/lhVcep5cKh+gHsSIHRXv4pkTOurzGBlukFw3yjGC
         U9RlSbFMalIzt2nSyKNb//Y31NdT1YVaQU91mRWhVlyM9NQy1KLjJqRZTneJmIcPOHab
         f794x5S+nFrEDKt16un87KEFPFS0ozB2aYxxxNAn0k/CTAc3tbzA2HR9btMP51Dt2aUa
         t//6zCKyBTu2yGpOmiLnCvakkXFRUbwQJ3VvyqXkr4ADNNHgjL+suJqaUKHODtL1TAc4
         xgm7Nsi5J4884GyLKuDz7eQgXUkUa34w372nHIaBhLrTWkef5CPjPo8TeBNYBRK5zV4E
         vl0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        fh=wCIOpJQyiP8VeZlolNoA1XO9FW23F1OuwBl1CikaXV0=;
        b=n24UgORI+X+S1eJdVFLNMcSPSiA72K0OhpULUCRgmDgbMxsYDGB5c9kxG9dT59a7SJ
         65HLhREV0AzNWE64y1OGN7i/mmY7jwooYND/lJnia7lK8kis1XKWprOg5QeeY5QxAKJV
         fsJ34EFMFpIZDICcorLquPZ43EhZW/7xkG0ij69dtqsXPmaIdOxoVqTWr1h7bOI4TVaX
         2drx0L+53Bdzu/Xu8UO4B9bJNDn116lUvoZAFTo6tXzSIgNwZYLX0WOcOxwTzAdOOIUp
         Od7COngObRkfGx07T9fvMencGHs8YJ0A1eOYGfIP8Au4Uhj1mJt+2uP8nO6eGDPoA9IA
         8/ww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122420; x=1796727220; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=jUMjZgeZtx14F3oDiCEg6eURHvyzijJ+m04qsmfUQKb2lObA6w0cJuoyVFixt66hdo
         wtuFSiVyTjE7Ubp4D/kJ6RAvD5cgwnVQc5TkQC+Wwzojasz7I6tqPija7ap3KsxI+Nw5
         gEeuWzmkZNhpUjaqkFo1Y0fF+G85VzrsQSfEwn+eK4POTI9yQlkBB0wQRXmdq0KHY3ls
         kOIJgKNztzA1rDyJNtNXD7KEpf2lVRB+ON/3dzYxH9jKTBl7aMDdtV9bkj2ef38AWNEj
         gNNNyLsdUjiskeEUf18JTKgR1SDbHZb5RrLJ7uP3zrZ5UeSHk64Y9Mh12LectLyHJYow
         smNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122420; x=1796727220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=yO1cbcfy2cZy51DpQdzwfTVJtmcQtljbia6m8efbiMJvBFafSRndJlcD7DpUYrNQBI
         g+i5/cAl9iAYHgW8aF2nME4r6igvKpQUDo1Gd9nfu4IkuX44LFhCV2A5dJPyzLLOqbs8
         bzvkOeV4r9LEGOfcF+b+AAsqDLHKfqpGGdYiyyxcOfw7E/jibw8qBITSBuZ9GdH6TJku
         uYCIX9gl+cFHMmoB+ydGMlPhlqe6081zZxF9wVSQjNqo5ke1GUQ+0fbyOmElngk6Ctcu
         XkJf018PtA+7TtT7A01g8LHUatwK6bUOMTVqJHnQ+d3MRxdb3DlYSn/fWEUHTyW7x5kf
         t/nA==
X-Forwarded-Encrypted: i=1; AL+hErGZ56xU19jprOxOQVQhhW6hKu+Dl+ObDOiJCQ7tGxnxb2mqWxgGvTDu9t43LZcsT3T6+Y6NVW9kxA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/7RJDNtaxlQl5ZKHAW7K8zIOfJAYD3/f57yFd5R3JYZ5Ucez1d
	WAVKgREgJq5PK30V5zspn/nzyaJKQfVjTe19OIwBTBT7mYzhXnp4CblJ9kIy36yjGnAWCVwaLA6
	25opzdCjgDaj1qD3WtKG8JzeIvGfjkHM=
X-Gm-Gg: AZFdTZdyocqDJfqViLk7LRZ+EeJlawD2Ll/E7p1ch05EyRsX4wKvaA7nK+XSxlotgai
	YBhywUuSEuqZQ+m0NBFGRAk63Xedekav6Ukv64IsPGebCVfqxzvwaOM/WHxM9tXMP8O7+fiCKMx
	8CkLn63G05PnmTV07JJQhw1x9K/hOe5LmyO7tcFalIH65LQ1WFi1b+pQXnPPJ4LpttJVQhwK+Z+
	kLVpg2WPJjEyW9qNtDFFC8edbxxvuaAEi1MxU4KS4KEO65pMu8YdTvqym7kQujmrT+QdGhVT4Gf
	1lDW4SptTdDoHRR8eVq4FL8HOK4o/UF4es1sA7NasJNho4NOJwf5XtAHTx7Dnopk7OSvgcpNh1V
	gWM27XrpODkbg4VGukNS373jhHOBNAzCGnfqc4g==
X-Received: by 2002:a17:90b:3d50:b0:3b4:d312:8fb4 with SMTP id
 98e67ed59e1d1-3b4d31292ebmr26119059a91.43.1796122420493; Tue, 01 Dec 2026
 02:53:40 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com> <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
In-Reply-To: <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
From: Chunyan Zhang <zhang.lyra@gmail.com>
Date: Tue, 1 Dec 2026 18:53:03 +0800
X-Gm-Features: Aa3M54oKVnFexD_SO-JyNStb9teBHLPXmTkIoUtTyUytHWqkreh3SaqMP6C4ASU
Message-ID: <CAAfSe-uyETDTxp4zyLWbLHAiRhtmz=AR_N3bOPhY_aqA8OYCwQ@mail.gmail.com>
Subject: Re: [PATCH V2] riscv: dts: spacemit: k3: add USB3 port A (DRD) nodes
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, spacemit@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Junhui,

On Sun, 29 Nov 2026 at 01:15, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
>
> Hi Chunyan,
>
> Thanks for your work, but I found an issue when testing this patch...
>
> On Thu Nov 5, 2026 at 6:31 PM CST, Chunyan Zhang wrote:
> > Describe the DWC3 controller and its USB 2.0 PHY for USB3 port A
> > of the K3 SoC.
> >
> > Only the U2 lane is described: Port A's SuperSpeed PHY has no driver
> > yet, so the port runs at high-speed (maximum-speed = "high-speed").
> >
> > On the K3 Pico-ITX, Port A is a Type-C connector behind a FUSB301 CC
> > controller, which is not described yet. Nothing configures the
> > FUSB301, so the port relies on its power-on CC mode. Enable Port A
> > with dr_mode = "peripheral"; it is device-only until the CC
> > controller is described.
>
> In my testing, this patch alone does not make the USB gadget work unless
> I manually run the following command after the kernel has booted:
>
>   devmem2 0xcad30040 w 0xA4080401
>
> 0xCAD30040 is a register in Port A's USB3 PHY. It seems that even when
> using only USB2, the USB3 PHY registers still need to be configured,
> so USB3 PHY driver support appears to be needed first for the gadget
> to work properly.

I re-ran it from a clean environment and confirm your finding: with
the DT change alone the
gadget does not enumerate, and writing 0xcad30040 bit[10] by hand makes it work.
So the U2-only description is not self-sufficient, and my earlier test
result was misleading -- I was focused on adb usage. Sorry for the noise.

Please ignore this patch for now.

Thanks,
Chunyan
