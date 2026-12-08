Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C562606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 10:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ozvJBUfQ;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GhK/WwDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=; b=ozvJBUfQ5K2M8b
	AgiXCB6IesfcAlG1ZNgAimVw7Hf3gKtEn1ibOH7vRrxKAyySGPFXjMLNk/lSGhCrjYQWg0f/bWzCX
	/f3XwlK7acUEcRNio6h5xSu2Yn2ArrxYshJ9NpdzGOxyHFpcgPrDH7zMhREl+nV0rP2fMjS8qYd3J
	51HwKshM65op0IceXHY8qFgE3Pq+ODGIux05vsso+XTQFf+lRKuN7B4kwJPsoPezSWxh2ZQtWjZcj
	ycN6WYmFaV4fQp+PND35AX3bYozgKkB4jgyZgavl25Rv9Dx2a/HUq3QNIIU7vSfhaFbM6pRxuF4bD
	Pf5o3d1im2NauoYwWeuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasaO-00000008mF5-0sEv;
	Tue, 08 Dec 2026 10:38:16 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasaG-00000008mEK-3WeF;
	Tue, 08 Dec 2026 10:38:10 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S;
	Tue,  8 Dec 2026 10:38:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796726285;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=GhK/WwDs7KLC51wDe6mtDNcNxAHnlvBadzAc43PNIEHMkzs36SRn2ZbS1lYM/MTpa
	 SwiZExndDVCgpkSn+jdOmMAH7AtTM65LpdyeSj104Tcu5mS/FgAEM8fZzQsQuIhlec
	 GKkkQAGAJmTvsgBTKEU9uNAfqky8IJjZlCkAddVQ=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261208103804eucas1p1fc011014526369da246585c4adb8b522~vQQlhefIK2523425234eucas1p1-;
	Tue,  8 Dec 2026 10:38:04 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261208103803eusmtip236c0da9d43ae7d910faa4e726168d50e~vQQjz8SJ82613026130eusmtip2c;
	Tue,  8 Dec 2026 10:38:02 +0000 (GMT)
Message-ID: <397762e6-7cb9-4aa7-bc7b-62274c757376@samsung.com>
Date: Tue, 8 Dec 2026 11:38:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
To: Wandun <chenwandun1@gmail.com>, robh@kernel.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
	pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	baoquan.he@linux.dev, rppt@kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261208103804eucas1p1fc011014526369da246585c4adb8b522
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
X-EPHeader: CA
X-CMS-RootMailID: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
	<20261208024932.2843062-8-chenwandun1@gmail.com>
	<CGME20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0@eucas1p1.samsung.com>
	<06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_023809_176485_AF527E94 
X-CRM114-Status: GOOD (  11.53  )
X-Spam-Score: -3.5 (---)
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 03:59, Wandun wrote:
> On 12/8/26 10:49, Wandun Chen wrote:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
>> kdump can omit them from the vmcore.
>>
>> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
>> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
>> ELF headers do not pay the cost of splitting memblock.memory entries
>> at NODUMP boundaries.
>>
>> Mark the regions from an early initcall, after iomem resource
>> registration, KASAN initialization, and arm64 pKVM setup have
>> completed. This addresses the boot-time issues reported in [1].
>>
>> The main reason to use early_initcall() instead of any other initcalls
>> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
>> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
>> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
>> as early as possible in the initcall sequence.
> Hi Rob, Marek,
>
> This patch was reworked since the version you reviewed: the marking
> now runs from an early_initcall instead of unflatten_device_tree().
> I dropped your Reviewed-by and Acked-by accordingly, could you take
> another look when you get a chance?

It's fine from of_reserved_mem perspective.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


