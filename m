Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242351;
	b=26WmVrYQDonIG+2qug1ic8kbQU3Ej1zCYwbPa4uwd1Z2LWrF9WgWa/auAM8NarWAwv0l
	 gmSgF/f/rwQB35Um4aVYxhJmELpBZhY75nu8vZgWw4bbiYPDCYE3NK0YEzlYrzPM9/ZQs
	 WecgdA7NuYU9YR73dx8dwxbq41Uoobd5/e+euhnO1yoc45jYSCsXqqy9bOCt4ptKVd680
	 +t1Rrw2+Fceg8V14vcBUsP7VDIUZ9BYivou/5F1VLCTMHvbUwmSA1bvpXqERD8W19KNbg
	 zaiM24lxM+nojCflZtli5W4q/o0T5LAUNYAtWOY1QNnnbvcQQJyjvu4rBPRGoo5iG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
	b=ma/hnYiKBIXMxMHRMAHTHirVWH80c3ve/7mutePwycgOzrw2TNYOZC5Y989Si6xRGmQ3
	 3HEKvOqf8XSykjKJw4p23QVTBWKukTFKltFK2sb3a5dyZEX2K9bkoj/YMvY3Mg+Kl91bv
	 FYsw36iz8RIg3gQwgOii3GApurMsVweeCMx+HiSvZWdEYhtU+AOZN3ddSWBi417GdCZqm
	 jebHYuYQldnxeA60YZ40/jXU1bFPi54krZrPck73S0MiaCVllx36h9JQ25Vq1QtKhZ7pv
	 Ohmi/uB3W5ClbgOahrN0cOGxMxcnvx+KkiA5jKXvgzaOxwf3f3pbreoDm3ZB6SaoRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nP69jaFD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8EE60A2611
	for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 09:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8EE60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nP69jaFD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1739696f8f.3
        for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 01:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242350; x=1797847150; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=nP69jaFDrpTa+WluvhV9FS+tmrY4Sq7z9SufCLoFYOrK6u74jDZnv4SKuaxLkvZ1d3
         an1ZuUm5ki747bS+QZ1CIpoQ31ooUHpKvbeuoKgw4GBRXyAGUbLnu/al/d50PZaQm5LW
         KnhyoDt2+A30FIn3iXLpDa5m5IZPl2xLvR7WUgBLL+//jqQTw5KBhU/ITRsXYzzLt4yA
         IlRHcc4UupncS5ZlYza0WhCMsmEMDdrw926mphGvgl9BBO0wI+5SuBeVAuDZwm2kOnjX
         PpSEb0+8OQK6fn6/CqsMyoN7gS+o8iWy5lxIScH/2iD93pAPbxv2goavu9gF7N2N7/iJ
         WLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242350; x=1797847150;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=QyxNvUs7aTU7Tm2s8Iokp1W3bvs+PYQjrG+OHo1aKTJIUt5lzcbxuToB5D28khmFf3
         rVHQhDoI+qXxr1FrWTYmWdRM8zBLpezawm4ov3RSiDfu5OpoZWnGdg2G8EotrAQ0Zs57
         JZNcR0rejjiJS8WrxlB7tcfNe6UpVkoTaNxxFCiGnBJgJ4P6/TGw3j94T3EcDyGhlHv6
         wtekCcCq0EMqtikgatXSQ+mGiphP5o32vcJ8fB9KstU1/TOmIV+9aXa36SkSjYTjjZ6e
         HNyNG/0EDaexv3mtlcMMJCEPFLVk+lQzr5/jPM0GULc2rDko0nsd3UUgVtu0SucGxLxL
         ehJw==
X-Forwarded-Encrypted: i=1; AL+hErEZtbuazMggxw9EcUmEp/3LVC3opo9oNxtevVA2/BTJvl4Ki15ym5HpkjAF5bAKa3WQ1rBgNRcqEw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFuCvgRT0BAqz+7LrzXQqErvB4PNBmGKqLs133gWZjbtt+Y6SA1
	XC1qewTnHT2/14+UyQ+TcxpeLuxncgp+SE58Iz6hrkVaqiuvJ3hz8fb/RFQHCJqMDvs=
X-Gm-Gg: AZFdTZdwDSq145p7ux8IYTJHVrdLIrLvVnlhFIiwbGWiGHtHFGfVhPJELgCZhjKft9f
	b2dmyEl1jRIRE2l3/ruXyXiT7/9gCIPzzOY4zr0SRhFY29NNBVoGxpi4hb2eZjWTpUVOVaZziCA
	Vb/G0zspgnpNSgxoHNQbO3G3YzVXDNHCa3KNXmnD/iGaSYE6uf/ZSUiaqRdZ0MK3Ydu78Dd5laI
	RPWMtHKeQ9TUA3WYRU0VyfUtjlY1616Kbrss9K8pE24QWXvG05cxZ2JyTq3yGuY7C06nWnM91/p
	ACwWzo0u66CFNYjfPBDF9JxIlv4rjmeOUr+41MGOgVgRtbRlvioH8EQ/pFFyg+PHuoiUFZfnDuE
	bLnfvXqW9FqwbICFgrRzYFICeRaBowPpG2fdC18wx/aycCRwCb8qkefqS98xvWPSyn3OlniDHUj
	C+wRZ4HCD1Ba/tqFGMvL6WLmtPMn9D6Iw3D/Nydes5YL/zfTBAlNK+3jK1frsr/GI7sf6bzBWa/
	cgNRCkWdAVKjvWiTxIHVUiYHPLtNrL3TWmVB8Ka8GUmrvMURy/m+ptDeE9wp7vilR9hfOhJnbnB
	sWV0bv1Xik146iM3c7k6+JSxWd2HuQq0HV/8XiCCCSbdW+WD5N9P3aQc+j5kh8WcuBOPoNAhlyY
	pSNfXnXU5bADodkiQrPdU5Q4C31Y=
X-Received: by 2002:adf:e00e:0:10b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4e4e837f047mr7997621f8f.42.1797242349649;
        Mon, 14 Dec 2026 01:59:09 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm8999327f8f.10.2026.12.14.01.59.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:59:09 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Yixun Lan <dlan@kernel.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Mon, 14 Dec 2026 10:59:08 +0100
Message-ID: <20261214095908.40719-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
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

Hi,

I am reporting crashes and silent hangs on an Orange Pi RV2 (SpacemiT K1)
that go away when the CPU frequency is fixed. Since the CPU scaling for
this board is now in mainline (k1-opp.dtsi + cpu-supply in
k1-orangepi-rv2.dts), this probably affects mainline users as well.

Caveats first:
- One board only (Orange Pi RV2, 4 GB).
- The kernel was 7.3.5 with Armbian's SpacemiT patches plus some
  out-of-tree additions (watchdog driver, Wi-Fi/BT DT nodes). However, the
  K1 clock and OPP sources were identical to current mainline (v7.4-rc6):
  drivers/clk/spacemit/{ccu-k1.c,ccu_mix.c,ccu_pll.c,ccu_ddn.c,
  ccu_common.h} and arch/riscv/boot/dts/spacemit/k1-opp.dtsi, compared
  file by file. cpufreq driver: cpufreq-dt (dt-platdev, "spacemit,k1").
  None of the Armbian patches touch drivers/clk or drivers/cpufreq.
- I have not reproduced this on v7.4-rc yet.
- Firmware: OpenSBI v1.3 (SBI implementation version 0x10003) and U-Boot
  from the Armbian image.

Symptoms (with the stock OPP table, schedutil governor):
- At boot, ~19-22 s, shortly after userspace switches the governor from
  performance to schedutil: "Unable to handle kernel paging request" on
  valid linear-map addresses (a 2M RW leaf mapping that is present),
  several CPUs faulting on their own per-CPU data, often on IRQ entry
  (add_interrupt_randomness); then "failed to stop secondary CPUs".
  Also SIGILL on a plain "bge" instruction and random userspace segfaults.
- Later, under fork/exec load or just the normal workload, a silent
  hang after 37 minutes to ~26 hours: no oops in the console log or the
  ramoops record, only the hardware watchdog resets the board.

Load used ("churn"): two loops of
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done
(the second with sleep 0.05), roughly 100-200 fork/exec per second; no
disk I/O.

Results (measured, same board; boot series reboot the board and check
for kernel faults ~5 min after boot; numbers are failed boots / total):

  configuration                                  failed boots  load test
  ---------------------------------------------  ------------  ---------------------
  stock OPPs, schedutil                          6/13          hang after 14.6 h (a)
  stock OPPs, schedutil, max freq 1228.8 MHz,
    buck1 fixed at 0.95 V                        -             hang after 8.2 h (b)
  stock OPPs, schedutil, all OPPs at 1.05 V      0/12          hang after 37 min
  stock OPPs, performance governor (1.6 GHz)     0/12          52 h clean
  single OPP (1.6 GHz) in the DT                 0/97          48 h clean
  single OPP, later build (c)                    0/36          24 h clean (d)

  Variations under schedutil that did NOT help (failed boots / total):
  ASID allocator disabled 5/10 (4 kernel crashes, 1 userspace segfault),
  4K-only linear map 2/4 (series stopped), CLK_IS_CRITICAL on the CPU
  clock parents 9/12, reserved-memory changes 7/12, delaying the start of
  tailscaled 8/12, removing zicbop from the DT 7/12.

(a) an earlier build of the same tree, churn load.
(b) normal workload of the board, without the synthetic load.
(c) adds an unrelated 8250 patch; same kernel config.
(d) churn load, with the Wi-Fi and Bluetooth drivers loaded.

What I infer (not proven): the problems are tied to the use of DVFS, not
to the 1.6 GHz OPP or to the voltage alone: a constant 1.05 V fixed the
boot-time faults but not the hang under load. Note that every stable
configuration ran at 1.6 GHz; I have not tested a fixed low frequency, so
frequency transitions and the low-frequency clock configuration itself
are not yet separated. I can run that test (e.g. a single 1228.8 MHz
OPP) if useful.

For comparison, the vendor kernel on the same board (Armbian "current"
6.18 SpacemiT build; its config has both CPUFREQ_DT and
SPACEMIT_K1X_CPUFREQ, I have not checked which one binds) has run the
schedutil governor with a 614.4 MHz - 1.8 GHz range since mid-November
without these faults (it has an unrelated NVMe problem after warm
reboots).

Questions:
- Is there a required sequence or errata for changing the K1 CPU cluster
  clock (the ccu_mix frequency-change/FC path) that the mainline clock
  driver does not follow yet, e.g. switching through a safe parent or
  extra delays as in the vendor driver?
- Has anyone seen this on other K1 boards (BPI-F3, Jupiter, Muse Pi)?

I can test patches on this board. Logs (boot oopses from ramoops, the
series results) are available on request.

Workaround in use: a single opp-1600000000 entry in both cluster OPP
tables (deleting the 614.4/819/1000/1228.8 MHz entries).

This investigation (running the boot series, log analysis, and drafting
this report) was done with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
