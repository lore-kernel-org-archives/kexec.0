Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B49D606A322
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 12:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQk6m5a9;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mvqmdlk/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=; b=hQk6m5a9oxJpfB
	l9NIKhHuDrEd/eGjKNC34d//lu0mmKU4f20nhPJMkqjqg18ooQ63L9JDvjCVXXAe2C6pAaM7cX0xf
	YeP48QAoRBNkB5tzbRoeZSFKazKo5s4eG8RM/vo9UdRZcfIKM6fwXAhSAGHvK+QC8YFgEWJbq1tKa
	hjPNQSbIQc1uduYSzaEwOyQvW2/XiQlD2UPGtKRPW8biDofOApDkxmskd9LvSnxCBES+099ZQRulJ
	IDhvSpaJWggrnCqd1QUJI6EdbVEjXld63SmN82WKfKAI1NVsEIJYxHvvYRUZHx3EFIp8SoBYNrWr0
	MZROPSkqm+Q6Wod82FGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSW7-00000000IGZ-39M2;
	Fri, 04 Dec 2026 12:35:59 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVU-00000000IBS-3zWc
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 12:35:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796387720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=;
	b=Mvqmdlk/rt3F69Y4gI9xmoS0nJGWahBKQWie+53hyYNUPmGWWWSIzOGuhaTV1WHtSjUsz0
	WO8PCh6ATxLvGGkuMHCD1eKaP2e5pLtMmiJQ1MHrqUW7wKr8rxcXCbHNlOs99anrjjQyEF
	jg5gm/+ki8m7iSqHEUOqQ8gEk3JmU0o=
X-MC-Rep: binary re single
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-JYrYXdIKMIuPeHWpOtGWpg-1; Fri, 4 Dec 2026 12:35:18 +0000
X-MC-Unique: JYrYXdIKMIuPeHWpOtGWpg-1
X-Mimecast-MFC-AGG-ID: JYrYXdIKMIuPeHWpOtGWpg_1796387717
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8de9c88ebcdso276967b3a.1
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 04:35:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387717; x=1796992517;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=;
        b=TcGGU/gsoiF59ENFL6aCO3V2QDtPCwsSroMzzofIwXP2UdD+HUzJk2RhTRa0Kq/oK4
         0F4QzQlo70utyEZtCD6EEp8aD8BujtxG1nJ7iJ2vfZMP3MCemojar9bsjcBkCbOOh1/k
         V3nG3f5jv8wXYJTy8qI0pSiwkOaKfV9kz8M+nSaPcBReZ4/FLxZfU9Idn9J1zZ2EBT90
         5gwfCGGL8heVUX+2tBjqyBPhDu7MjF5jw6n4U/TS/bUe7MbT+pcr5IwWGxNA3Xgff0np
         IU28e+YLX3uD6w0F1HIUHk2p46EwBLsZ13BIOfBaYjDofSXbNHdkjf2Np4pgDFJt1xiU
         VV6Q==
X-Forwarded-Encrypted: i=1; AL+hErHbFhrehjjG/u8syTiUGyOOSmmhOiCEtTSDbu/DrMV835B6d0AGKfjJ4tiy29FqSCSHNXj/hw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHxYII63pNxU48kw33WqS0mDEs+wROTPYPZuBhCI/30ZVvJRsLm
	t0Dy1JEgs21/iPxlMrEf9X4kUolEOt4iM12QX0Q+HG3W6LGnQcQ6tzRG8tVZVWDvpPYkxhTEJ4u
	iKbbtVEaL+79sjZa3rOXBmyea6Yxat0tJVvjG86YJE6KLNNNj8xIgMZlDbLJ0Vw==
X-Gm-Gg: AZFdTZfPRWgeNC8hZLRUQHMekTQsti22mLJ6jnUq2FE67AZoL4wXiZjFxqVsk+z5LL5
	Ax56UDKxQPVtRQh1hSRRCCbQjo1cLQZh3lw9LyGPNlcFlBko7qbM1PBCbEnju7itO95LrNYZ1UM
	EpQjrdfNpRtQJ+GXcDCUmESJDzzxHwnUnjl4VwO2uKkzDs+8P6v+ceC6XHrFoZn9ZMHlcJDiLwa
	VdWt6Go6JajZqY2naj22i8qaSxs2WumyBOQNg0ntzwYxUU2rnoA/iQWoywf5SzItuD8NfLr5aYM
	/gc2pyvhnCyRC6t3Qaho7cghC5zQ+rRhVpKAgRvkq3GmjxGzJKXeR9LXNLO1L3s0CZJiOZHJbe1
	Ao9CFNcL81m7faD6Cc0JS9SEPvytuMIqTPQ/jK+00sEpDKntLlOTi6O371NjMqkStbXtNrXVLJC
	EVC+SPm2zFIDFfRLo31r3B7C7JFRWdwJ3nc9Vfw38x+ic=
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr1360672a91.22.1796387716535;
        Fri, 04 Dec 2026 04:35:16 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr1360648a91.22.1796387716029;
        Fri, 04 Dec 2026 04:35:16 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b56e:4079:c15a:a28d:6bbe? ([2401:4900:1f29:b56e:4079:c15a:a28d:6bbe])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm9200012a91.2.2026.12.04.04.35.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 04:35:15 -0800 (PST)
Message-ID: <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
Date: Fri, 4 Dec 2026 18:05:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv7 00/13] kexec: Use BPF lskel to enable kexec to load PE
 format boot image
From: Mukesh Pilaniya <mpilaniy@redhat.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Philipp Rudo <prudo@redhat.com>, Ard Biesheuvel <ardb@kernel.org>,
 Pingfan Liu <atlarge80@qq.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
 Jeremy Linton <jeremy.linton@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Simon Horman <horms@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>,
 Vitaly Kuznetsov <vkuznets@redhat.com>, Viktor Malik <vmalik@redhat.com>,
 Jan Hendrik Farr <kernel@jfarr.cc>, Baoquan He <baoquan.he@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, kexec@lists.infradead.org,
 bpf@vger.kernel.org, systemd-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Dave Young <ruirui.yang@linux.dev>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
 <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
In-Reply-To: <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jCBQSwxPWrz5lP20BS9NtVma1HpJjkNdNIITQ1E6BQg_1796387717
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043521_101338_8CF53180 
X-CRM114-Status: GOOD (  40.06  )
X-Spam-Score: -2.8 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
> Hi Ard,
> Hi Jason,
> 
> I've been testing and extending your efiloader-kexec branch
> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?h=efiloader-kexec)
> and I'm preparing crash/kdump support on top of it. Here's where things stand
> in case it’s useful.
> 
> Your branch's base had drifted behind mainline, so I rebased my local
> copy of your commits onto current origin/master (3f963696da44). The three
> efi:/efi-libstub prep commits that have since merged dropped out on their
> own; the remaining six applied with zero conflicts.
> 
> With that in place, I built the branch unmodified (rustc 1.99) and
> confirmed all four PE formats load via kexec_file_load(): bare Image,
> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub and
> suspended at ExitBootServices(), as expected.
> 
> Along the way I hit a couple of build issues worth flagging. PTE_ADDR_HIGH
> was undeclared on 4K + 48-bit PA in kexec_efi.c; I define it (and its
> shift) as 0 for <=48-bit PA in pgtable-hwdef.h, and the branch now builds
> under both PA_BITS_52 and 4K + PA_BITS_48. RESUME_SCTLR_EL2 also still
> referenced ENDIAN_SET_EL2, which mainline removed in eab76a8e1880, so I
> dropped it to get things compiling on current mainline.
> 
> The kdump work is five commits on top of your series:
> https://github.com/mukeshpilaniya/linux/commits/kexec-efi-kdump/
> 
>   arm64: kexec_efi: Drop ENDIAN_SET_EL2 from RESUME_SCTLR_EL2
>   arm64/mm: Define PTE_ADDR_HIGH for <=48-bit PA configurations
>   arm64: kexec_efi: Implement crash (kdump) kernel loading
>   arm64: kexec_efi: Support crashkernel=,high and CMA for crash kernels
>   arm64: kexec: Enable the EFI loader for crash kernels
> 
> The idea is to carve the loader's working region out of crashk_res
> instead of alloc_contig_pages, and let a crash-specific EFI memory map
> confine the capture kernel to crashk_res — the memmap is the confinement.
> elfcorehdr is placed in-region and handed over via the cmdline and DT, and
> resume just reuses the existing cpu_soft_restart path at panic. On the
> probe side, crash kernels keep preferring the raw Image loader (cheaper,
> and it doesn't need EFI), and only fall back to the EFI loader for the
> PE-only images (UKI, zboot) that the raw loader turns down.
> 
> I've taken this through a full kdump cycle end to end and get a valid
> /proc/vmcore for both a bare Image crash kernel (via the raw loader) and a
> zboot crash kernel (via the EFI loader).
I've run the same full kdump cycle for the UKI formats too, and both
work. So the end-to-end coverage is now all four PE formats, each
producing a valid /proc/vmcore:

- bare Image            via the raw Image loader
- zboot (vmlinuz.efi)   via the EFI loader
- UKI (uki.efi)         via the EFI loader
- UKI with zboot inside via the EFI loader

> 
> A few things I haven't verified myself: the DRTM boot-CPU affinity (which
> Abhishek has already covered on real hardware), deprivileged execution,
> and the taint flag — those are still on my list.
> 
> One limitation to note: dm-crypt keys aren't delivered to crash kernels
> loaded through the EFI loader, so that path doesn't support encrypted
> dumps yet.
> 
> Right now this discussion is still hanging off the old eBPF-approach thread;
> I think it'd be cleaner to start a fresh thread for the efiloader work so
> it's easier to follow. And I'd like to understand how you're planning to
> get this series merged, so I can line up the kdump patches to fit in with that.
> 
> Thanks for the work on this — it's solving a real gap for UKI/zboot kexec.
> 
> Thanks
> Mukesh Pilaniya
> 
>> On 21 Oct 2026, at 12:06 AM, Jason Gunthorpe <jgg@nvidia.com> wrote:
>>
>> On Tue, Oct 20, 2026 at 07:47:19PM +0200, Philipp Rudo wrote:
>>
>>> The reason why I and Pingfan abandoned this approach and went for eBPF
>>> instead was due to security concerns. Our premise is/was that the EFI
>>> stub must not be able to harm the running kernel. Be it intentional or
>>> not. That's a guarantee eBPF with its verifier can give but a simple
>>> file signature can't.
>>
>> This seems too much to me, I think the approach of signature
>> verification is sufficient. If you can load a module then you don't
>> need to fiddle with some covoluted EFI attack. Distros should include
>> their EFI signing key in the kernel keyring so a standard UKI passes
>> the test.
>>
>> The eBPF approach fails from my perspective because it never actually
>> runs the stub code or using the EFI entry point. My interest is to
>> actually use the EFI entry point, not just treat it as some convoluted
>> zip file.
>>
>>> But that still leaves the "unintentional malicious" case. Meaning,
>>> that someone tries to be "smart" and does weird stuff in the EFI stub
>>
>> Buggy modules exist too, it is up the signer to take a position on
>> that, IMHO. How can you have an "out of tree stub" if the only things
>> loaded are signed by the kernel builder?
>>
>> Regardles, Ard's suggestion to move the execution from a kthread to a
>> user thread could provide enough isolation to mititgate even this..
>>
>>> Two more comments with my distro head on.
>>>
>>> First, kdump is extremely important to us. So the final solution needs
>>> to be able to load a crash kernel as well.
>>
>> And you want this to be a UKI too?
>>
>> I'm not sure it is so good for crash robustness to have so much more
>> complexity in the boot path..
>>
>> Though I wonder if you can run the EFI flow when initially loading and
>> staging the crash kernel? Then stop at the exit boot services and wait
>> for a crash before jumping back into the flow.
>>
>> Jason
>>
> 

-- 
Regards,
Mukesh Pilaniya


