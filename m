Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921825;
	b=k1tw2tR9uLHcPPfbkacWRqclEUPn1rc7TTTOZkMYXqFU8SW0ISeF1h4xlcebjtDeN1a6
	 1vyWFgi6H/V5GCTAYA7vCIJmNh84cUS56kS/gVqP75h9O48VpSTm4JSuee0Oj7FJGaw8s
	 +Z3/SiyZUsvVGwSkXTgYQI8iTGUNLiIg2JZJWIe/5KrZD+0qD8BqzznDZQ4P7CwPdCoy+
	 V+2/c0OmzVGHZFdbVzXtue0gcY46YJbiMJ/MLajjNiz7jkAvzF6ABiT59Y/WzbwE5GrTw
	 OA/A9S1sE4rtwWSKvi45TrwNt3MJLNpI+MMs4dVAxGrrjHv25szIlhtGNurrLW0e+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921825;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=JZUVSJnsOww5EQ6f/tKirv6oXwN9pXPnuYN/1xA2fBA=;
	b=q6SddAiPR0eJ2vxcZVJexC8Zp52IkS2vvWWwR7r3rytiheONnEEr06uQB9NL8BJQIhYE
	 yuRGzCRzuDX06YUnBPvJ0soG6fRM7Ip2XSTg6ft0l1CgldiYj2+RyN2Yi+uy3Np5j3G0u
	 WePFpF7t62XxZslJc7SSF7qXoYBe6H930itztdXg4JBK5K+MJqOqKzdE+9Aloq/D5HnIe
	 9ghRvgGWUVW0TIWWGd8JpEsVfrsc3vOUrySnpyHC6ybfFHBYQyKPt0V8JcqEeuUvg0ygN
	 FJfMIPqQcD7TmW3LnGmwY7IM0ICbLvYbuLlsn6KWbO6frAh0f0i4eUBNj4WXvrBXsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Lt2YfXpF;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C735606A31A
	for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 06:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C735606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Lt2YfXpF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1797921776;
	bh=JZUVSJnsOww5EQ6f/tKirv6oXwN9pXPnuYN/1xA2fBA=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=Lt2YfXpF/IhHmDy2FKOroDodurlkLtpekIn5d2AoCtToDUfnQpNyiEJROo4E93LLh
	 aZ3gokTeB5ymMWsTUWrAHMppOR2HKOrITgTl4CqPk6EMPfUdD1/EX5z7wlvhGKfcDE
	 e0bAGefIazStLQVK5rjew0Bo4SWCDQcbg8DqlogU=
X-QQ-mid: zesmtpsz8t1797921772tb56295cc
X-QQ-Originating-IP: kkZHEAm4Qjc3qitr/59NPc/XIp6pVS33W2G/8pko2qc=
Received: from [127.0.0.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 14:42:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2152934769706151605
Message-ID: <76D41FF49AACA961+1627c568-c3d7-444f-88a2-78f9a0558d1d@linux.spacemit.com>
Date: Tue, 22 Dec 2026 14:42:50 +0800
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
Subject: Re: SpacemiT K1 (X60): two harts both succeed in one lr.d/sc.d
 compare-and-swap
To: Andrew Gaul <gaul@gaul.org>, linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
References: <CAHLJwRn-i7-ekcgephTZWszzeKB-WQr7TSnbmvEzNGUFMCF21g@mail.gmail.com>
Content-Language: en-US
From: kevin zhang <zhangmeng.kevin@linux.spacemit.com>
In-Reply-To: <CAHLJwRn-i7-ekcgephTZWszzeKB-WQr7TSnbmvEzNGUFMCF21g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OQhZ3T0tjf0aoQMZAxJ/8Y/wbUSS2lNVw/4s8zlH4KQE4gDCFZoyroha
	kERd2vmGgErSnJGEg/QXwh+05OSpHktK1C0mZ4ckY9eq+whzHK+mX343c48AyQVP5PfDsZC
	G3rtqVkh7nw9Ebykp9BKfrenRHnnLNxb7y8R5d1NXZ/a2hkdircJ1iadSdvIi8x5dh3YBzT
	nLRRjLRZZjuoM5iGVL+i2GKaGA3rrH5CBGmIpYGn+aptdTQknSt6YHxmHsuH7RdetO2H+Z1
	U5p9mN38ZpAG6h+i4SuHJoW4bZrv5cvTg1SGzcRuZSSYcqZjNfwY3/8yDzxDuXBthSEek4T
	kY27uTELfM6yYQzX+cYM6Nv1UsxbkqQZakP99Tsao/wfG55mdt8FEVVh2SYuierpvjm1I63
	4SQjulDoVRzx6XZMpxm30Pxh2OXljlyAqlGs2PLW055ETNqkend8L/D5e9ftZyLrTuYp0ys
	kAtEfoUbBNyxI3XgLeiK/xBAM7moH7Cvd9tOLEWa+Wt0z/G84o/9BzWINMuGWqsHWSiDRFv
	9KHO9KU/dgKbQ8LFbHq2gGHy/xPS8OO7g4rtTMG8P1A3qpWW0pNRxUT6ID07agzuopX81qN
	zmbSsn2X7Q2Ii7uOIlEd6Lq9ZQnq/FXWYTbaSrQHECX3JO9akuqcyBLCCUAGJALKQTxsyHs
	fAWoLyldq7ZAtajDFv49aN/QhguUWxyH96ewxu8Xfa+20n6sPQhJefzPXZ2Nw/ZGIcNxuos
	Z18e74oJr+cN5n7yEh82imM6rOqeq44V5RtLxZRyMFWkx94QsKxE5mUzxE0OW9V91XsEy1L
	AeUXsxcaSI5YX3A6Lz7UNxI/58psD0PvZT2sw8NUVgeHw4DWIusIX5XPjaAkkN0YmkUOZ7V
	SpmyUlCNFw5TQuxqGUI55IZCIMn+mom40ApRIZW60JMPu+b2AN+kFmSHN5tCCciziH+lt8s
	Jeavbc6x8l+wIxtMqX3h7tXEQ44pTRAIPzh30E6Ilb6xj6DzXv2PFyRxK0kJoycfP3rb/Cn
	J/P7w2LLTYjnL2YY2eCHJihtbz8SrGRKCm8OYK+bRIPQfgdxMF
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

hi, Andrew Gaul

On 12/21/2026 9:27 AM, Andrew Gaul wrote:
> Hello,
> 
> On a SpacemiT K1 board, two threads racing a compare-and-swap on the same
> 64-bit word can both succeed. I found this while debugging crashes in V8's
> parallel garbage collector, and reduced it to the small program below. I have
> only one K1 machine to test on, running a vendor kernel, so I cannot yet say
> whether this is the core, the firmware or the kernel. I am posting in the hope
> that someone with another K1 board or a mainline kernel can try it.
> 
> The test
> 
> Two threads walk the same array of 64-bit cells in order. Every cell starts
> as 1. A thread that reads 1 tries to swap in its own id with lr.d/sc.d.
> Exactly one thread can win each cell, so the two win counts must add up to
> the number of cells. On the K1 they add up to more.
> 
> After each win the thread also writes to memory that only it uses: six sd to
> an advancing buffer and one sh to a fixed word. The fault needs those stores.
> This is the whole loop:
> 
>    1:  beqz a1, 9f
>        ld   t0, 0(a0)        # plain load of the cell
>        bne  t0, t5, 3f       # t5 = 1; cell already taken
>    2:  lr.d t1, (a0)
>        bne  t1, t0, 3f       # lost
>        sc.d t2, a2, (a0)
>        bnez t2, 2b
>        addi t6, t6, 1        # won
>        sd   t0, 0(a3)        # six stores to a private, advancing buffer
>        ...
>        sd   t0, 40(a3)
>        addi a3, a3, 48
>        sh   t6, 0(a4)        # one narrow store to a private, fixed word
>    3:  addi a0, a0, 128      # next cell
>        addi a1, a1, -1
>        j    1b
> 
> Results
> 
> Double wins per 5,000,000 cells (100,000 cells, 50 rounds), one number per
> run:
> 
>    K1, default (sh, six sd, cells 128 bytes apart)     6, 8, 6, 8, 24
>    K1, buffers touched before the first round          4, 4, 4
>    K1, sd in place of the sh                           0, 0, 0, 0, 0
>    K1, sb in place of the sh (cells 64 bytes apart)    3, 10, 6
>    K1, sw in place of the sh (cells 64 bytes apart)    5, 3, 5
>    K1, sd in place of the sh (cells 64 bytes apart)    0, 0, 0
>    K1, no buffer stores, sh only                       0, 0, 0
>    K1, one buffer store                                0, 0, 1
>    K1, cells 8 bytes apart                             0, 0, 0, 0
>    K1, pinned to one core (taskset -c 0)               0, 0
>    SpacemiT K3 (X100), default                         0, 0, 0, 0, 0
> 
> What this shows, as far as I can tell:
> 
> - A store narrower than 64 bits (sb, sh or sw) is required. With sd in its
>    place I have never seen a failure.
> - The 64-bit stores to the advancing buffer are required too. The narrow
>    store alone does not reproduce.
> - None of these stores touch shared memory. Each thread has its own buffer
>    and its own fixed word, in separate allocations.
> - Page faults are not required: it fails with all buffers touched in advance.
> - Cells in separate cache lines fail most. Adjacent cells did not fail.
> 
> An earlier, longer C version that used only GCC's
> __atomic_compare_exchange_n behaved the same way, so this does not depend on
> the hand-written assembly. That version also ran clean on a StarFive
> VisionFive 2 (U74); I have not run this exact program there.
> 
> Inside V8 I also saw a second symptom that I have not reproduced standalone:
> after a failed compare-and-swap, a plain reload of the word returned the old
> value rather than the value lr.d had just read. Earlier instrumented builds
> showed a plain ld whose result was used by the next two instructions as the
> old value, while the destination register held the new value a few
> instructions later. My guess, which I have not confirmed, is that a load or
> lr.d is being re-executed after another hart's store without re-executing
> the instructions that already consumed its first result.
> 
> Possibly related kernel hang
> 
> One run of a variant of this program hung unkillably in the kernel. The main
> thread was unmapping one thread's buffer while the other thread was still
> taking page faults in an adjacent buffer. Both worker threads had exited by
> the time of the hang, so the lock seems to be waiting on a holder that does
> not exist:
> 
>    INFO: task gaul-s16-0-0-sh:2125650 blocked for more than 614 seconds.
>          Not tainted 6.6.36-cfarm #1
>    Call Trace:
>     __schedule+0x306/0xa20
>     schedule+0x48/0xd6
>     schedule_preempt_disabled+0x16/0x28
>     rwsem_down_write_slowpath+0x1e8/0x54a
>     down_write+0x52/0x54
>     __split_vma+0xde/0x30e
>     do_vmi_align_munmap+0xa2/0x3c4
>     do_vmi_munmap+0x98/0x116
>     __vm_munmap+0x8a/0x126
>     __riscv_sys_munmap+0x14/0x1c
>     do_trap_ecall_u+0x11a/0x12c
>     ret_from_exception+0x0/0x6e
> 
> This happened once. It may be the same fault hitting the kernel's own
> lr/sc-based lock code, or an unrelated bug in this kernel; I cannot tell.
> 
> Machine
> 
>    Board:    Banana Pi BPI-F3 (device tree model "spacemit k1-x deb1 board"),
>              cfarm95 in the GCC compile farm
>    Kernel:   6.6.36-cfarm, vendor kernel from Bianbu 2.0rc6, built 2024-10-06
>    Userland: Debian 13, gcc 14.2.0
>    CPU:      8 x Spacemit(R) X60, mvendorid 0x710,
>              marchid 0x8000000058000001, mimpid 0x1000000049772200
>    isa:      rv64imafdcv_zicbom_zicboz_zicntr_zicond_zicsr_zifencei_
>              zihintpause_zihpm_zfh_zfhmin_zca_zcd_zba_zbb_zbc_zbs_zkt_zve32f_
>              zve32x_zve64d_zve64f_zve64x_zvfh_zvfhmin_zvkt_sscofpmf_sstc_
>              svinval_svnapot_svpbmt
> 
> What I have not established
> 
> - Whether it happens on any other K1 board, or on a mainline kernel.
> - Whether lr/sc is required. A double-won compare-and-swap is the only
>    detector this program has.
> - Whether it depends on which cores the two threads run on.
> 
> Questions
> 
> - Can anyone reproduce this on another K1 board, in particular with a
>    mainline kernel?
> - Is there a known X60 erratum, or a kernel or firmware setting, that this
>    matches?
> 
> A longer write-up, including the V8 side, is at
> https://claude.ai/artifact/9EoG3hiFL6cSTjcAH16nY1
> 
> Build and run:
> 
>    gcc -O2 -pthread -o scav15 scav15.c
>    ./scav15
> 
> A correct machine prints "double wins=0". The cell spacing, the number of
> buffer stores and the narrow store can be changed with -DSTRIDE=, -DNSD= and
> -DNARROW=; "./scav15 100000 50 1" touches the buffers in advance.
> 
> Thanks,
> Andrew Gaul

I haven’t seen any reports of the same issue before. I’ll use your test 
case to try to reproduce it and confirm the problem.

Best Regards,
kevin


