Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58847606A338
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 07:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w/nUfejX;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=d/NPWX0s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K7YmPqcHy5GXInC2346HsC6Fi3mOtY8rbczaPsLLr8Y=; b=w/nUfejXeNlkrd
	3nKMXVMAEdXUWPhYEOHo5FnP3FiT8x6joYVbJuQzcM/17SFdde0bo3pZVTRHMI3/ipwghsV/hZp15
	yLUkdaRu7XIGmRNjrnefBqCryghfVdI8z4eiNQFun9Pr/KG+/3FlU8QqVzlfMtN+Lc4t2MKk/4wYq
	VhXrS/Sc/G4vUatkgPPDHJl05fVdf48NZluS4Tf14ZiJZRG7XVXYNecsVhBeL0gksmP2XgSLiLpM8
	vrHJTOjvHBsMvukGj/wR0B+5670Uk5nlz5YQXrJretol2gQUrQzVA7BxOVxJMHeMjK8dY3isuuwFs
	pg188IlzTrtRtFdGcmzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0fK-00000006WjF-1la6;
	Mon, 14 Dec 2026 07:40:10 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0fG-00000006WiZ-1GqZ;
	Mon, 14 Dec 2026 07:40:08 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=K7YmPqcHy5GXInC2346HsC6Fi3mOtY8rbczaPsLLr8Y=;
	b=d/NPWX0sx1e64lAA3g0TFdAiaTZf81B7OfcE/W0UUR1zittViVf+Uh0PmKEV+rj9qnHJe5nJt
	DJu9ZIZy/kpRqsXtT4cJME4uVBjEBcyXIZ8OoyKkJLZz03He8q6EMJpmRJLb+hYbq6AI1cCK2CH
	bEeSv3StZs0q4WIBJjyLUGw=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jnsVL1Qdsz1cyRG;
	Mon, 14 Dec 2026 15:38:18 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A3FC040563;
	Mon, 14 Dec 2026 15:39:55 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:39:53 +0800
Message-ID: <c032d860-c712-44e6-94fc-99915aa3f4ee@huawei.com>
Date: Mon, 14 Dec 2026 15:39:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
To: Mike Rapoport <rppt@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@Red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-11-ruanjinjie@huawei.com>
 <179717188471.3624414.10906911884708599352.b4-review@b4>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <179717188471.3624414.10906911884708599352.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234007_031894_494E77BA 
X-CRM114-Status: GOOD (  21.46  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/13 22:24, Mike Rapoport 写道:
> Hi Jinjie,

Hi Mike,

> 
>> The file-based kexec system call places segments with kexec_add_buffer(),
>> which takes them from CMA when kexec_alloc_contig() succeeds, to avoid
>> copying the payload at kexec time.
>>
>> When load_other_segments() cannot place the initrd or the DTB, the
>> segments of the attempt are dropped but their CMA pages are leaked.
>> Release them with kexec_rollback_segments() in the retry loop and in the
>> error path of load_other_segments().
>>
>> The loop makes progress by advancing buf_min past a segment placed by the
>> walk.  kexec_alloc_contig() ignores buf_min, so once the pages of a CMA
>> segment are released, the next attempt can get the same region again and
>> the retry makes no progress.  Disable CMA for the retry.
>>
>> A CMA segment can be anywhere in RAM, so moving buf_min to its end can
>> raise the walk's lower bound close to the top of memory and leave the
>> retry with too little space for the initrd and DTB, failing with
>> -EADDRNOTAVAIL.  Only advance buf_min for segments found by the walk.
>>
>> Tested with a non-crash kexec_file_load() on QEMU virt, 1 GiB RAM and
>> cma=64M, which places CMA at the top of RAM.
>>
>> Before the fix:
>> 	The retry leaks the CMA pages and kexec_file_load() returns
>> 	-EADDRNOTAVAIL even though RAM below CMA is free.
>>
>> After the fix:
>> 	The kernel and initrd are placed below CMA and the second
>> 	kernel boots.
>>
>> Fixes: 07d24902977e ("kexec: enable CMA based contiguous allocation")
>> Cc: Catalin Marinas <catalin.marinas@arm.com>
>> Cc: Will Deacon <will@kernel.org>
>> Cc: Breno Leitao <leitao@debian.org>
>> Cc: Pratyush Yadav <pratyush@kernel.org>
>> Cc: Andrew Morton <akpm@linux-foundation.org>
>> Cc: Yeoreum Yun <yeoreum.yun@arm.com>
>> Cc: Baoquan He <bhe@redhat.com>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  arch/arm64/kernel/kexec_image.c        | 12 ++++++++----
>>  arch/arm64/kernel/machine_kexec_file.c |  2 +-
>>  2 files changed, 9 insertions(+), 5 deletions(-)
>>
>> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
>> index a2a7c283b3318..1cbb3c73c6e95 100644
>> --- a/arch/arm64/kernel/kexec_image.c
>> +++ b/arch/arm64/kernel/kexec_image.c
>> @@ -109,11 +109,15 @@ static void *image_load(struct kimage *image,
>>  			break;
>>  
>>  		/*
>> -		 * We couldn't find space for the other segments; erase the
>> -		 * kernel segment and try the next available hole.
>> +		 * kexec_alloc_contig() ignores buf_min and always returns
>> +		 * CMA memory, so disable it and keep buf_min.
>>  		 */
> 
> "always returns CMA memory" is not quite right, kexec_alloc_contig() can
> fail and we fall back to the walk. The point is that it ignores buf_min

You are absolutely right; the current comment is inaccurate and needs to
be corrected.

> and buf_max, so advancing buf_min past a CMA segment does not prevent
> getting the same pages again.
> 
>> -		image->nr_segments -= 1;
>> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +		if (image->segment_cma[kernel_segment_number])
>> +			image->no_cma = true;
> 
> image->no_cma is set from KEXEC_FILE_NO_CMA, and here it becomes

Indeed it is.

> internal state that disables CMA for the rest of this load, including
> the initrd and DTB on the next attempt. That's fine, but please say so

Yes, you are right!

> in the comment so nobody mistakes it for a user-only flag later.

Fine to expain it.

Thanks,
Jinjie

> 


