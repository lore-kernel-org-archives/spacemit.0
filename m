Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373429;
	b=W4/X+c4arrr7f1EdZ60G22yck4A4QemV/jnNAEdwAhDZUpEEveLwcAFCmQDDb4l4BwtA
	 odgJT6+HH4qGp6Ek+fcFkLbwSosGxlp3Fau9yfiunrlxyuQVLjllDpWL0C7n0sxISavcp
	 nVAIHFfRZtuNY2M/K5EC1CC61Cbxeav0xxRNN9Jj8WP/6BrKeCnnI5P+VPMWU8UEq5wpI
	 ZUIQh7DrBVOOAHBRTWf3lBIQo7Ui3g86W8HoJsARGE9pQ22NEOIy/AfB/j8W5Vd7gKZyl
	 Js6OzpuzETg9gYUZ6jwsOlux+KcnPEbR0YB7IssLF0FeY9dxxeYWWX65GFDJUnU7ugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
	b=iNlcL9skQZeUk208YvOE0d1/1ks0jTHioiTBwpoBTU7SgyzY4vsQxP9u9NI7nkmZOQZl
	 sBmpwsEyvueZ0jPkGoJIvGWF6sqP0b07vVtiTf2+rKfXReAJTbDGAQIvRWePeKzGEYL5N
	 QsT7qp+lRa63OJGHR3mmvqHqSClqHArl128xvrM7RyB12w2P0zuS7sJ1RvgEkcuhWWc48
	 006nvTJaSY817buLTRxnUk3EqEirQAjTz7FnPls6MK075qEcGEQ7r95d6lfRmKnPmYpzG
	 4y3QkPZiCasvaee8cI73UX9IXO1HRk80qveUjN3FgONPXzM/BZjpotQMfiORpxr95SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=IX4rOsrR;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78033606A31F
	for <spacemit@lists.linux.dev>; Tue, 15 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78033606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=IX4rOsrR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso813771f8f.2
        for <spacemit@lists.linux.dev>; Tue, 15 Dec 2026 14:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797373428; x=1797978228; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=IX4rOsrRhsMUZXtInO3ZURFJtaf7H21YBHYdb5K4V0iV4D3EWed73Hv7sZlE/4ePfj
         3qcfpy/9u8VpYjCzsRr7yIZbwfzbjCOLm7pU8xb5K6K9/ZXFp9aed0rljQywIra/jwgi
         Sbt9lqxtwJZ117VN5x270YGbjRyGzp+4UnDe6cCOI9CKpcmFVNy4MSAy6KRky+zAxwGV
         5YXQrKNku9ua0TcTJa5L6/q3UIx5C2AiqEZIkv/fNvCR0iYDSjgP5E+Ydr7mA0MiJZaB
         v22lJl0tKVm6hsDCSQnQL+T1ygh3WHUATJIMm8LTNGh7Y/iyeIlTp6CK+4TUB/dlVJ3G
         8Wdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373428; x=1797978228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=H8prJASumIaMyLisSlwZCDPSCWcQsK3CV5MoMMLC7pwAwCa+EqXhCvM/TbOlKg3WsL
         ttvl4VUyY3mmCk8lnJF28ZYBujAxFTSyjIV58hiJGZIZeaFqcLx+wGnfLZe2EkpYe+ZI
         RgCvyvJ0LqZtCgwX0mGDihx1Na3oSVuXzjFc4MUta73XZVEQs8Kcl66fcTvtRercuMGA
         s6R0Gg/HitaPB50du3t8VRrSrW6wRMjP8CjEGAUqc/wqsi1x5naRLVvlZiZJTuDa+R9A
         bpVu78De2nXMbB3FGcRB5ABtyHoPt7+tJG9h0+r7JKSYoBHM2wGFz4ZbP6gwy3rgoLhL
         nrVQ==
X-Forwarded-Encrypted: i=1; AL+hErEhZeg6AqhZ7fuSffL1tGYXARXn36e2BmtbEbHPB7v+viXysLoczPUXiDOiGk1bu8vEP8EDZT3lLw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEkBVgG7EQzC7dRorhNA97warNQbyS57Ac+dVPMEDndK56r5BwU
	NC/Ry8fHncf/l0OFBKTp9gHsTAlnaIMCkOIEoeylLjoXGmYYeuL4HGGNyeyKGuGhXaA=
X-Gm-Gg: AZFdTZc/qPT6YhXVuvguHPzubmiyDy6PGpz5iQQuYQRsIkrNRdpRzKuDzhKFL4A1Ir5
	CGFBl9532gLWyyFwyLqcJvx9fFhZZlHRV3GWJfm6Om4I33F7Txdoup3c0cPUGeqLIgsr/9NmpcF
	3nu7VRGoEK5VqKroowzMzNLq6X6jQLlfeP11XurcRw3OO4qnnClK8CDi1KmpNrVahV3y0adC2w1
	aef+GZPPQbOOPh3CzbmYSriaLoCdQZzlsBuQN21TaHXy3WjqpeSme4Atm+WCR5HKC2IxQbdbHEQ
	bPU/IXbwYqfSrkgMo1ZDLvvXmsPat87DL1KP/JZuKuobYICWULezLpf6DiAHRBHTX6EGUtVol7M
	sAt2MzNX0qMrkl9zYCj8ZAj1vj0uXe4ZStQozAurUYrl75RhPlw7uhnXBtNAdEi+L2YASbhljJI
	HCwDm+kdxVpTF/SemycQ93xLH9ftmcUWXAhh2Xxupo8k4MsSEHvAyyU7gjOAzv9uXKpNtllzgW3
	GlG7kbZ1HUfx9x/toWDgJABa3m9uAsaOTvdToiTB54deU54riIYZdcDQqkzf8ha/7Q0OKUJfNgm
	ugVFs3M2nWVHYmjprWEfUZjaHgaqOGyUXLLEP8stx5Q7Q2ER0otu9SsK7wcZ5fnXb9ApuMXMCut
	zPvR5mm11dKmDjC2WgWqwdMDyZr8=
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4ea5c41f2bbmr1301508f8f.33.1797373427535;
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1222338f8f.11.2026.12.15.14.23.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Natanael Copa <ncopa@alpinelinux.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Tue, 15 Dec 2026 23:23:41 +0100
Message-ID: <20261215222341.64978-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
References: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Shuwei,

Thanks for the quick reproduction and the series.

The mechanism in your cover letter matches the boot-time part of my
report: with every OPP at 1.05 V, the faults at ~19-22 s went away
(0/12 failed boots, against 6/13 with the stock table).

I am less sure it explains the silent hang. Two of my runs hung even
though BUCK1 could not have dropped below what either cluster needed:

- "all OPPs at 1.05 V": in that DTB every OPP of both clusters has
  opp-microvolt = <1050000 1050000 1050000>, so no cpufreq request can
  lower BUCK1. Under schedutil with the churn load it hung after
  37 minutes (one run). I did not read back the regulator during that
  run.
- "max freq 1228.8 MHz, buck1 fixed at 0.95 V": scaling_max_freq was
  capped at 1228.8 MHz on both policies shortly after boot, so from then
  on neither cluster needed 1.05 V. It hung after 8.2 h.

A correction to footnote (b) of my report: that 8.2 h run was not the
normal workload. It used an earlier variant of the churn load, the same
dd loops writing 4 KiB to a file on the NVMe disk (oflag=direct,dsync)
instead of /dev/null.

So the hang may be a second problem. My only stable configurations so
far kept the CPUs at a fixed 1.6 GHz.

Frédéric's BPI-F3 result (12 h of schedutil + churn on v7.4-rc6, ~10.5M
transitions, no fault) suggests that the hang depends on something in
my setup: the board, its 4 GB of RAM, or my 7.3.5-based tree. Thanks,
Frédéric, for running it.

For your long run, the churn load reproduced the hang most reliably for
me (stock table + schedutil: 14.6 h; all OPPs at 1.05 V: 37 min):

  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done &
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.05; done &

Since the hang took up to ~26 h, I would treat a run as clean only
after about 48 h.

I will test your series on my board, on my 7.3.5-based tree (your
patches apply cleanly there): your reproducer first, then the stock OPP
table with schedutil, a boot series and 48 h with the churn load. I
will also run a single 1228.8 MHz OPP to separate frequency transitions
from the low-frequency clock setup itself. I will report the results here.

This reply was drafted with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
