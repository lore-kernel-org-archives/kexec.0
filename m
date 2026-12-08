Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2B8606A684
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H74gHl4M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNRuDU+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=; b=H74gHl4MzqR8Pu
	PwUTlOYFylOCwNez6HnD8Xc/V8RNWYGQmpiVK4BfqF5U/tuPW8LRByAs851FRKT8rsIQ++4Z7VMOA
	fdSCT0OjxKIXi/6MoFEVfrvr6+sIfsvr3QEU2Y7ET0Ko+QQbqVXTnw/sAYEY28JVNKXZEErQHi1Hq
	dmf9P6Rpdwvz0LxTDj16PP5qk1v72ISey/dAWBjwsM2A+YqWANsyYEytAQbgfhDBfIlNfnno0kKa0
	Agbre563ZkIQhkdcz8Ae2ZTNHaNoLD6aGnNo0qehGrw7hA+PtJId11H0YaZd6JEJWIgNNvtaTzWqX
	0crK3la0ptsT1Yf+nvIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalQN-000000083WG-1CSh;
	Tue, 08 Dec 2026 02:59:27 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalQL-000000083V4-0G6w
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:59:26 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso876722a91.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698764; x=1797303564; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=uNRuDU+bOg9uiQ0IDCyz1UqSR6GONXmsj1Yn23OK6DFupZOZ06grcystQp0Qz7q0Qv
         GFPQc6Uv+ZEGTEblJPs0u3Gu/tp35KgGfEP+4IV6xgGIu3AAQFqAHDeNAJ9N00Ycw04O
         X3OGMJeXIPj0fCIZr0mO1xcdWSYSHq7TEk7aThPeylsd9hP+OKDkJ3eCYHEFw/ts49hV
         fQkkv76Noyjj2al5QFAP0eLQHFbmE10Dpw7ps3EmxFHpKQXIqUbIAIeTiOaFf1x1yntQ
         XZlKXF4BuvTjiJ6lBvPuljI2SeHsOw0I+OZGXKF6hdWK+urNDX2CQ8qWk8sZ3NCPqA0r
         D2ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698764; x=1797303564;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=RMqoesA7ym/zEWc4seH8Q4P1ysEAhLD1ml+fL1E4fZtBde6hpPuSY8fbtLY64IPfMO
         fDQpF0JoKMKu2CZ/B6jENMSz1yWJnN6CbScyi91UjboSWW5pODHSHPl8ry+gU1Tlo7FZ
         s4/1vfjPfQthQTO68VV9TIyyIORBH8DG/vtNDAS1xnqVyaKwM2zFw1bnpmq/z9hEaNcR
         FgEGrf9xWp+AtBylM6Jy0LQlzIEVwCcMSEhCn0vODfdHLXGklw8GVDdgH/hjZz9plAkr
         A8MS7H9NCK1/bLVU+GZnJlwKf/h/RClzfTPH8rIIf46tlhNDFjNP2nJByzwVBJvCdkbt
         gcSA==
X-Forwarded-Encrypted: i=1; AL+hErFXgiAwREFcktxBZqcklKBK35VpZEMY7yUP+xl78C5zjaaVm41XkFlAigB6FYtf+EEE1486ug==@lists.infradead.org
X-Gm-Message-State: AB4q+uFncNe2PRrhND73NYQ7CGUIq13hgK7BfMrE86YLnXCPoHshJzw9
	GcmlhdFs7OiV86EFaBkM9KT9vMAvogxw5amIhZA2pYa+g8eU7ezfje7q
X-Gm-Gg: AZFdTZdsGGQutWZ4EEANP9PvemKbzNsN7IrXNDoKwUGTGsMkXj2wjHVgJP1hVOH2c5g
	WylkNnNNYFWVBcGLqt/JjomlUH5w2jBFTFcnaUaBtcDmwXWMQrq4Sz9iz0I5sghVHh4r91SeCgi
	N+xIwiIAw6vzpl9e0+/qbweCXxgEuCRRx+unRjBA5HHnLQ0upIMYWsPM8RPboP8KEP4CeLnbYBj
	iY6gdNVQeRWXpj8uDoLV4JiJxNN6logBePtC5+rRK+5CRrDF1GscpI37nsMMwCbQUMsDDiTawNR
	/4ypHTPuyDuNUF09lna7yjQ88N3mMAnuoQ9JsWcp73lFfkCQC9KAfpOIgjVKZuqxriQI/3XpPgp
	INHQbrQsc/ll4WHd25+LZMHiOBRmycidBryIgIS7WDZkN2dI1xun4/BMCn94rA9sq2qj0md8cQ7
	hJoR2n5+HF98ARmgQ/2+IBaKRM2xid9BjVEyuPm30RPgELkx8tPFd4SWlmt9Qy0fB9IcKf15jar
	7+D1Dm1NXKpP3CHa0Nx/j0dtOCUP+Ddri5YGr9MYN5vCrAAN/9q6u6nkSq7VUmCHT8N5Idl1kFp
	5+s5KlAsudv3uYWNAmJvlSiUu8aaPPtLsQ4=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11578076a91.60.1796698764040;
        Mon, 07 Dec 2026 18:59:24 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm1760609a91.4.2026.12.07.18.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:23 -0800 (PST)
Message-ID: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Date: Tue, 8 Dec 2026 10:59:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
From: Wandun <chenwandun1@gmail.com>
To: robh@kernel.org, m.szyprowski@samsung.com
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
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185925_115477_185DE4EA 
X-CRM114-Status: GOOD (  23.61  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 10:49, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.

Hi Rob, Marek,

This patch was reworked since the version you reviewed: the marking
now runs from an early_initcall instead of unflatten_device_tree().
I dropped your Reviewed-by and Acked-by accordingly, could you take
another look when you get a chance?


Thanks,
Wandun

> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index a5cd8c2fffc3..4c1ae270814e 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
>  	reserved_mem_count++;
>  }
>  
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;
> +
> +	for (i = 0; i < reserved_mem_count; i++) {
> +		rmem = &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
> +			continue;
> +
> +		memblock_mark_nodump(rmem->base, rmem->size);
> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);
> +
>  struct rmem_assigned_device {
>  	struct device *dev;
>  	struct reserved_mem *rmem;


