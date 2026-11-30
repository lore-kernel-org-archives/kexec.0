Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A6E606A32F
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 01:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rq+PZ1Hc;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4iEMP0HQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FwmiWbRLbSVVt6TPt3uoiYhyKpSUuNv4oYvm7HwgKYk=; b=rq+PZ1HcnK/ZnB
	R8yn1wcFZtLvcfmHflLQCf+klejbS7Vm/vTTG58Y0VWM61X+Z0b7MeRdFDnjTQDtAuhuP+gqVQFik
	cCYousCTtprdauNUtohxc3UL5ryesSJJa7EfmDHkYAIcyaPfVb8TT9XC/ZA+CrPyw3zzqzR+EI4q2
	PsABv4K6VxsTD46tfcluDKdAD8GJ47ikkoK3i6lOVL4K8bcu+jdcbBG4kngG6qVrF7ed+z+Bwe/cM
	7U101CRPdW32YQ9HjNATcCfAHS3R7uzIrot2jrVjuEOg0ywoWrp72vJiCplMIB2jArFJ6jFSqggGZ
	gFm5t3VLqDbe/lkO0NJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqCv-00000002pIz-1e03;
	Mon, 30 Nov 2026 01:29:29 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqCm-00000002pHy-2Ngc;
	Mon, 30 Nov 2026 01:29:24 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FwmiWbRLbSVVt6TPt3uoiYhyKpSUuNv4oYvm7HwgKYk=;
	b=4iEMP0HQk32pnn3lemNUr05YyM8ec2Rg2usVW5EbyWREyplJ43DSFsSXUCQDDMcDJMG/coo1V
	KJ2We61PY1jEBdvWZaSGCx3WdeMgrrw0Xldpm7mNrcYD/dxLjYKK/Vg+5ldequUFAwsh94wmQAb
	83laYcjOz1g4mtIkvCjJ3+U=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jd5yP73kTz1cyQk;
	Mon, 30 Nov 2026 09:28:45 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 1379440561;
	Mon, 30 Nov 2026 09:29:13 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 09:29:12 +0800
Message-ID: <f2de277f-aa19-4640-985d-df12a9ee68ed@huawei.com>
Date: Mon, 30 Nov 2026 09:29:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] kexec: use phys_addr_t in generic
 crash_free_reserved_phys_range()
To: Jingyi Sun <1045704958@qq.com>, Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>
CC: Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav
	<pratyush@kernel.org>, Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Thomas Huth <thuth@redhat.com>, Sourabh Jain <sourabhjain@linux.ibm.com>,
	Pingfan Liu <piliu@redhat.com>, Benjamin Herrenschmidt
	<benh@kernel.crashing.org>, Anton Blanchard <anton@samba.org>, Russell King
	<linux@armlinux.org.uk>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_172921_297573_F264F249 
X-CRM114-Status: GOOD (  16.75  )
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



在 2026/11/29 18:28, Jingyi Sun 写道:
> The generic crash_free_reserved_phys_range() in <linux/kexec.h> takes
> the range as unsigned long, but its only caller, __crash_shrink_memory(),
> passes resource_size_t values from crashk_res / crashk_low_res.
> 
> arm64, powerpc and s390 provide their own crash_free_reserved_phys_range();
> all other architectures use the generic one. On 32-bit architectures
> with a 64-bit phys_addr_t among them (e.g. ARM with LPAE), a crash kernel
> region above 4GiB is then truncated to its low 32 bits when

Right, arm32 with LPAE will select PHYS_ADDR_T_64BIT, resource_size_t
will be u64.

169 #ifdef CONFIG_PHYS_ADDR_T_64BIT
170 typedef u64 phys_addr_t;
171 #else
172 typedef u32 phys_addr_t;
173 #endif
.....
180 typedef phys_addr_t resource_size_t;


 680 config ARM_LPAE
 681 >-------bool "Support for the Large Physical Address Extension"
 682 >-------depends on MMU && CPU_32v7 && !CPU_32v6 && !CPU_32v5 && \
 683 >------->-------!CPU_32v4 && !CPU_32v3
 684 >-------select PHYS_ADDR_T_64BIT


> /sys/kernel/kexec_crash_size is shrunk: free_reserved_page() is called
> on unrelated low-memory pages, while the pages that were actually
> released from the reservation stay reserved forever.
> 
> This was observed on QEMU (virt, cortex-a15, ARM_LPAE, 6G) with
> "mem=1G@0x40000000 mem=512M@0x140000000 crashkernel=64M@0x150000000":
> after "echo 0 > /sys/kernel/kexec_crash_size" the HighMem zone's
> managed page count stayed unchanged, while the low-memory zone grew by
> 16384 pages (64MiB), i.e. the pages at 0x50000000-0x53ffffff were
> "freed" instead of 0x150000000-0x153ffffff.
> 
> Use phys_addr_t for the range and the loop variable, and PHYS_PFN() to
> derive the PFN.

LGTM
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

> 
> Fixes: c0bb9e45f3a7 ("kdump: Allow shrinking of kdump region to be overridden")
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
> Changes in v2:
> - Say which architectures provide their own helper (Mike Rapoport)
> - Drop the unrelated x86_64 remark (Mike Rapoport)
> - No code changes
> 
> v1: https://lore.kernel.org/all/tencent_0EE98A1C2110785434DE9692533FF737DD07@qq.com/
> 
>  include/linux/kexec.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
> index bac11e940e74..e21dcc316bf9 100644
> --- a/include/linux/kexec.h
> +++ b/include/linux/kexec.h
> @@ -484,12 +484,12 @@ static inline phys_addr_t boot_phys_to_phys(unsigned long boot_phys)
>  #endif
>  
>  #ifndef crash_free_reserved_phys_range
> -static inline void crash_free_reserved_phys_range(unsigned long begin, unsigned long end)
> +static inline void crash_free_reserved_phys_range(phys_addr_t begin, phys_addr_t end)
>  {
> -	unsigned long addr;
> +	phys_addr_t addr;
>  
>  	for (addr = begin; addr < end; addr += PAGE_SIZE)
> -		free_reserved_page(boot_pfn_to_page(addr >> PAGE_SHIFT));
> +		free_reserved_page(boot_pfn_to_page(PHYS_PFN(addr)));
>  }
>  #endif
>  
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046


