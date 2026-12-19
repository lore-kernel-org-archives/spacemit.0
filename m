Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706263;
	b=lsO21ZZX1xep7ZQ3rpZBQetT0RH69vTqhMxjkaq/AjNpcGOPltx0JnEcPaZJVIGN98ON
	 /IcVb+0u9gJdjFOIdc/ckGL+sgVED0ZL/UsfDOZ+btH65eQj1aA59CwwyPp83uDrQGNOD
	 oTbcvL4b+xPjxE+sEyeXqv9UcVrwoQFCgykmAkMWkG+rM5nSfEPJTbhax8It6LDhL3NAp
	 gCFPPlSyDgOmdKm+AwmR6+OpnkZ0GXuBoorK+LnBungBVBzf30/GGwDP+IGI+rqxiNJSY
	 LJkiloU5+JO3wFRgAJQz2hNRaLGIMw673tqdTeXEWiXOn/9tcrKsH5+xhHsmkIRnf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
	b=ZBhHDLM55yyJ8eDksKN5rJjBs9J4GH+O0TIuyf0UWavdgEMGimSk46XC7GSlbDztwmtE
	 rfHK4gXZAaDln/xn5YFG9yeTUmLfud90+Re4sFiTFXiZMBYJROPVP973LRgec2+/nLKlF
	 WE8XgHwou9IL7G/OXrjBfLH6Ne/1mqVtaXm9kmsSML8btAq8GVl9noP1WR/28BONnmQz1
	 v23HGdkTwnL5xSoZZsNV647t3LtNgdXZeaIKhYABcUei/GGE9gLYwFz6vbvXTPQm3BhEu
	 QD9uiAf3Ue7LKlv/Slf2VcS+iJE7f2tIOyKLlvm8T8+NDXeOFM9TVHUiRVNHWjAv3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=BXpfbPNO;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E38D606A333
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 18:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E38D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=BXpfbPNO
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1117517f8f.1
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 10:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797706262; x=1798311062; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=BXpfbPNO3m/LPN4RavjuNu/xDByfXKLqXDpxsiHgoFkddXz3+ziBhINSFO8ncj56hr
         9w/1bEZS8XIXCOhcpotFcEjId8Y2SpazEEnvpRq1OL9Ez+Y6zh7I5ALagSBrgb0KmuvD
         mZwdrHk5S/YZ478KRDa1Gr92qLCDdr00meGsybnDTHHnC3qpru3mthZg7VSRpijOqEPC
         0Xli6g2VSpt2qlBR9n30vD43ToGSOcNEGotdad+KrjIcdSxVBSNJx84jxHd6XYwDnzla
         SG+vWJXkasq4zxXGBLWjrvgMKQ2XyMkJtzCRLsT22C6+FCCsaXpSI6avE6QqLpFnxToV
         kyow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706262; x=1798311062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=E7L6Q+5cCcAKB/uZg+Vw5J0GmvN0Qdlucx8rFo1kDlA1WDQhZe3riC099rp7Lixgd5
         25wmO6mmRgr2KPQQZSCL2cZtfwM9/PO8OjiKTo4C8NkM3E//DcjxrMzWrDMcv5Fm0Xvu
         F6W6aZjFNHulNJBEhTwIcCQfDovk3kZ84mFt+1Y6B16lQt4hkHX4ehFaajFN/ccj3aVA
         a/Bt6jhLqYyLiQ5/V6H813NtdKgZBZPkScnXwc69PHTSkCUL1z1JbLeiTd4gbGhs/uH8
         WX6mdhBwBiPDsDfowVwYyw1De4BH39TfSfo/Weq5/hk3yLiceebSjyUXdiWmCEFiQ6IR
         tdJA==
X-Forwarded-Encrypted: i=1; AL+hErFCmcvd7fQ0AzlzkrdzGkVOK/2hOW3b862LUDwg5COSPd9e4sFejzIh2FY2ZegDdNmxiIFXWOmVhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHXTq+mRLZeyzATHVA/6pmUsEwYKOdRtoR+C/R6ZxndxYR1buH
	BAySu7d6cE2Iry2dkQcXUheiPQYmMQDEC0jlHYx5bcjE8FHIDdv9xjmfHaP+OK7NCMU=
X-Gm-Gg: AZFdTZcH4Tv/ICxRCFOtvafp10t2yDgy/cZiPQa3O3prhO6bfLnnjJ+v9+oM/m+32fc
	EOYxl4PJxNKBHngaEnztRnFuX/pUeJeDoIvQtmIM/PAhfKi1CNQ0ywgKTPYNlnKe9DTgE9qqm1R
	j4z5YEg6L1d1aqhssS4HAYNhhYotcoVQbt5Lfe0kL44sISI4ZzZht+3RdusA5lN6lHIg/k3btV4
	g3fEFky1AIz9tMFDGJ5KSJAedseV29MONYnB2dqS/b6mwFcNMm6IsafjAbkcZiigMEa4604yf93
	Cf3cd8vtJYS3BDllcgdmldQsOYSDSN6MgopYZe4LUoJbT80ug8NUFmHgMO807rhg59rGE1Zg61q
	/a1mkJLm3HFp2Kvg6nNVN4hhJ9nm2syTAp0yJQjjSYtCmBIUor8x+5CJhI7AXFRQCV15qwgoGpg
	6N4kHNbDls7bxGK3SvmXzyFotX5sRd1SRQ7ykgfYzMeLcj0+pbpHRPDVGiD2CIg88KShuchu5dk
	F16Mi3mCsHiXmSLQmD9s6zP5EbNtmhLYaJcMP3ikEwIVYpzpA9FJC3am9kJAXtnYzfsVce6tKL7
	2yD2ae/z49gIQOQ3osdJCfyPDGtxWvkDWqdvkzeKWti7i8xmOYGoQh2azWq8S78BGSQCoLhTcae
	/sLlX5g7+6RRY2AY7WU1Z7JlfMi7m6FZsQR98blvuqy7AYZjTFpk=
X-Received: by 2002:a05:6000:616:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ee50514436mr8106506f8f.1.1797706260788;
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a452sm5745413f8f.32.2026.12.19.10.50.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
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
Date: Sat, 19 Dec 2026 19:50:54 +0100
Message-ID: <20261219185054.96141-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215222341.64978-1-varadi@v-m.hu>
References: <20261215222341.64978-1-varadi@v-m.hu>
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

Results from my board (Orange Pi RV2, 4 GB) with your series, as
promised. All runs are on my 7.3.5-based tree.

1. Your series, stock OPP table, schedutil

   - Your reproducer: no fault.
   - Boot series: 12/12 clean boots (6/13 without the series). So the
     series fixes the boot-time faults for me.
   - Churn load (the two dd loops from my last mail): silent hang after
     18.8 h. Same signature as before: no Oops or panic in ramoops,
     netconsole stops at the same point, then the hardware watchdog
     resets the board. For comparison, the stock table without the
     series hung after 14.6 h. One run each, so I would not read
     anything into the difference.

   During that run I recorded cpufreq and regulator trace events for
   20 s every hour (19 samples, about 0.5% of the run, roughly 2000
   switches to 1.6 GHz per sample). I never caught a cluster at 1.6 GHz
   while BUCK1 was below 1.05 V. The coverage is too thin to rule that
   out, but it fits the all-OPPs-at-1.05 V hang from my last mail.

2. Single OPP at 1228.8 MHz, 1.05 V, both clusters

   Same kernel without your series, DTB with one OPP per cluster
   (1228.8 MHz, CPU clock from pll1_d2_1228p8, 1.05 V), so no frequency
   or voltage transitions. Churn load for 48 h: no fault. The board was
   still up with the load running at 71 h, when I stopped it.

So far, then:

  fixed 1.6 GHz, 1.05 V                       48 h, clean
  fixed 1228.8 MHz, 1.05 V                    48 h, clean (71 h up)
  stock table + schedutil                     hang at 14.6 h
  stock table + schedutil + your series       hang at 18.8 h
  all OPPs at 1.05 V + schedutil              hang at 37 min

Both fixed frequencies are stable and neither the voltage nor the
1228.8 MHz clock setup alone triggers it. The hang needs frequency
transitions, and your series does not remove it on my board. With
Frédéric's clean 12 h BPI-F3 run in mind, this may still be specific to
my board or tree.

I am keeping the board on the single 1.6 GHz OPP in production. If you
have a debug patch or a tracepoint set you would like me to run, I can
do another 48 h churn run with it.

This reply was drafted with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
