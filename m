Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFEA606A323
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJiRLwMI;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=H6izO4zm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8Me7I/YXngQshK8Z7riMXXM9XJWCXrIiPkIvEkXjRs4=; b=iJiRLwMIbp91h9
	faMIftyNdy+iNWGYUnD8ZZfTCJ3P7k9NvOLJOLNUbHktwyKAeiYqMdr3FkweJqWPEpE5/RbQLODNh
	Q+5Pbvf5shx1njs1MKP4ulZpL1BRDWlL2y5auJlFdQ1ahlYC9LuNQPJIVclQcIDF9elV3OSV9559a
	1Ly2+pFOYq5VdOhCgp5qGMiE7BxNT5q/EdQZx8uNOZ78vcue9Nmw3HcgtcWrJYJ7Usxr32sLas1J0
	Lz0GTvq09F5/gqWrPYTS3M+2dqjEmk0/ThCgDIa8w8CiNtqdo419L7JBigy3JpNgzDuLljD00pBR2
	fmqrEEAnO4YPcqPyM5WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdow-0000000AOPn-0oDo;
	Wed, 02 Dec 2026 06:28:02 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdor-0000000AONw-40VE
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:28:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8Me7I/YXngQshK8Z7riMXXM9XJWCXrIiPkIvEkXjRs4=;
	b=H6izO4zmsbaPvKukgOXMm6O++NKi7bIBrALz17KtL3WEV/ZIrXXZ9nlvUJN2zRFQc3RBOCU3p
	QOPlLP9HaLrywQa5SO/4PF3umZneypMs8cxUk//He524BGgrpN8XOdhnWj3ESlpvEABpu4W/ATu
	RSTZq8suGO6aRkqC3BvI1Mk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jfST52PVCzpSw8;
	Wed,  2 Dec 2026 14:26:33 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id E52434057D;
	Wed,  2 Dec 2026 14:27:47 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 14:27:47 +0800
Message-ID: <fb236d97-a40d-49a7-84d0-5b1e4abedb08@huawei.com>
Date: Wed, 2 Dec 2026 14:27:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/crash: Include Elf64_Ehdr and RAM ranges in
 elfcorehdr size
To: Suseendran Bhaskaran <suseendranb@google.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, <x86@kernel.org>
CC: "H . Peter Anvin" <hpa@zytor.com>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, Mike Rapoport
	<rppt@kernel.org>, Eric DeVolder <eric.devolder@oracle.com>, Sourabh Jain
	<sourabhjain@linux.ibm.com>, Ionut Nechita <ionut.nechita@windriver.com>,
	Greg Thelen <gthelen@google.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261201172159.2671514-1-suseendranb@google.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261201172159.2671514-1-suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_222758_824390_8DFBF324 
X-CRM114-Status: GOOD (  17.37  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/2 1:21, Suseendran Bhaskaran 写道:
> arch_crash_get_elfcorehdr_size() computes the size exported via
> /sys/kernel/kexec/crash_elfcorehdr_size for kexec_load() with crash
> hotplug support. Unlike crash_load_segments(), it omits both
> sizeof(Elf64_Ehdr) and the existing System RAM ranges when
> CONFIG_MEMORY_HOTPLUG is disabled.
> 
> With --hotplug, kexec-tools overrides the elfcorehdr segment memsz with
> this sysfs value and truncates bufsz if bufsz > memsz, so the loaded
> elfcorehdr can be silently truncated on CONFIG_MEMORY_HOTPLUG=n systems,
> and subsequent hotplug updates fail. For example, on a default
> CONFIG_NR_CPUS=64 kernel with CONFIG_MEMORY_HOTPLUG=n, 64 possible CPUs,
> and 10 System RAM ranges, crash_elfcorehdr_size reports 3696 bytes
> (memsz 4096) and CPU offline fails with:
> 
>   crash hp: update elfcorehdr elfsz 8192 > memsz 4096
> 
> Add arch_get_system_nr_ranges() when !IS_ENABLED(CONFIG_MEMORY_HOTPLUG)
> and include sizeof(Elf64_Ehdr) so arch_crash_get_elfcorehdr_size()
> matches crash_load_segments(). Tested with kexec-tools 2.0.32 in QEMU
> under the configuration above: crash_elfcorehdr_size reports 4488 bytes
> (memsz 8192) and CPU offline updates elfcorehdr cleanly.
> 
> Gemini assisted with code analysis and the QEMU reproducer. All changes
> and test results were reviewed by the author.
> 
> Fixes: a72bbec70da2 ("crash: hotplug support for kexec_load()")
> Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
> ---
>  arch/x86/kernel/crash.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
> index e6f23933a6df2..49bc4bc5ebc0b 100644
> --- a/arch/x86/kernel/crash.c
> +++ b/arch/x86/kernel/crash.c
> @@ -433,7 +433,10 @@ unsigned int arch_crash_get_elfcorehdr_size(void)
>  	sz = 2 + CONFIG_NR_CPUS;
>  	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG))
>  		sz += CONFIG_CRASH_MAX_MEMORY_RANGES;
> +	else
> +		sz += arch_get_system_nr_ranges();
>  	sz *= sizeof(Elf64_Phdr);
> +	sz += sizeof(Elf64_Ehdr);

This is consistent with the calculation of the number of PT_LOAD phdr
sections in crash_prepare_elf64_headers().

182 >-------/* extra phdr for vmcoreinfo ELF note */
183 >-------nr_phdr = nr_cpus + 1;
184 >-------nr_phdr += mem->nr_ranges;
185
186 >-------/*
187 >------- * kexec-tools creates an extra PT_LOAD phdr for kernel text
mapping
188 >------- * area (for example, ffffffff80000000 - ffffffffa0000000 on
x86_64).
189 >------- * I think this is required by tools like gdb. So same physical
190 >------- * memory will be mapped in two ELF headers. One will
contain kernel
191 >------- * text virtual addresses and other will have __va(physical)
addresses.
192 >------- */
193
194 >-------nr_phdr++;
195 >-------elf_sz = sizeof(Elf64_Ehdr) + nr_phdr * sizeof(Elf64_Phdr);
196 >-------elf_sz = ALIGN(elf_sz, ELF_CORE_HEADER_ALIGN);


When I implemented crash hotplug on arm64, sashiko also pointed out
similar issues.

Link:
https://sashiko.dev/#/patchset/20260918100442.3841135-1-ruanjinjie%40huawei.com


LGTM
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

>  	return sz;
>  }
>  
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


