Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC74606A68F
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 01:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00mCWT7J;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=; b=00mCWT7JofzQor
	aq3PveXztYuB7N0apshw25P6xOO0r+KcJgZ7iQqt0WknQHchHTcpqaVK+E2C2vunfgT5Tc0DyuzeG
	njDOW4uuPI/b0cbFhhQTkL2cxf/j7M2YegvN4zNWfxGV+oSnDN1Xz+wIOmkRlpRoJU4QOa9gUCxPN
	w8KxXr+oleuAxYaSnLLaVRxhj+e8ePTNhFWxm4EUJePHVj/JM+T78ngzTB5a97j4huyqWOFq1CC4D
	mUviwZWXgXVdnocFzC9e0meEcBITCyUCW1mY71OWSTH6FHdDwG/i4n9pGlofEY8KZXdmIRl81ZQZ7
	7pT5LCQRUE0O+6PJJnpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMVd-00000000vCl-2hBj;
	Fri, 18 Dec 2026 01:11:45 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMVZ-00000000vBG-36hL;
	Fri, 18 Dec 2026 01:11:44 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=;
	b=Jw6BS9gPvUvaiRf/KPH2cHi+4bFCW+Q7FwyvWjBcUkud3vzcW92E/MmFVwZ5jK9zZhPoR78iu
	PTR9YGTdkZPUfkiC5ca0q+pInxzozyflTrORmCz0mDPtBcJgZQmrSdHtkptLoAcaA5oScrC8U1u
	hOvFNp2C1JNEcjRfiMnd+ys=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jr8hk24XVz1T4mp;
	Fri, 18 Dec 2026 09:10:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7AE644056E;
	Fri, 18 Dec 2026 09:11:36 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:11:34 +0800
Message-ID: <c99fa4fc-c85a-4086-90b0-08a82c15d520@huawei.com>
Date: Fri, 18 Dec 2026 09:11:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
To: Catalin Marinas <catalin.marinas@arm.com>
CC: <will@kernel.org>, <mark.rutland@arm.com>, <chenhuacai@kernel.org>,
	<kernel@xen0n.name>, <maddy@linux.ibm.com>, <mpe@ellerman.id.au>,
	<npiggin@gmail.com>, <chleroy@kernel.org>, <ritesh.list@gmail.com>,
	<sshegde@linux.ibm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <robh@kernel.org>, <saravanak@kernel.org>,
	<akpm@linux-foundation.org>, <baoquan.he@linux.dev>, <rppt@kernel.org>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@red54.com>, <prudo@redhat.com>,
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
 <20261127100925.3019877-11-ruanjinjie@huawei.com> <ayP7xut2AUUv3AJg@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ayP7xut2AUUv3AJg@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_171142_537001_2A345A0A 
X-CRM114-Status: GOOD (  11.95  )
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

Hi Catalin,

在 2026/12/17 23:12, Catalin Marinas 写道:
> On Fri, Nov 27, 2026 at 06:09:24PM +0800, Jinjie Ruan wrote:
>> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
>> index a2a7c283b331..1cbb3c73c6e9 100644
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
> As per Mike's point, maybe something like:
> 
> 		/*
> 		 * kexec_alloc_contig() ignores buf_min, so a retry could get
> 		 * the same CMA block again. Disable CMA for the rest of this
> 		 * load and search from the current buf_min.
> 		 */

Thanks for the review, the comment looks more clear.

> 
>> -		image->nr_segments -= 1;
>> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +		if (image->segment_cma[kernel_segment_number])
>> +			image->no_cma = true;
>> +		else
>> +			kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +
>> +		kexec_rollback_segments(image, kernel_segment_number);
>>  		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> 
> I don't have a better idea, so:
> 
> Acked-by: Catalin Marinas <catalin.marinas@arm.com>


