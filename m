Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA331606A683
	for <kexec@archiver.kernel.org>; Fri,  1 Jan 2027 03:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dO3CQkQ;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HxhbEZy4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=; b=3dO3CQkQpjxHID
	1LlyzTEpxVFaId4NqUT0Gf7G2HYEqo+uyMdOMo4aNWB8M04RHBvk6tUrwJC/TUHgf4vZt/YgRUHTG
	nBIg6PjiX0uKvPyv1ss/04zGIf4NIbmkhzg+eoyXXUC2xsOOABwx/bfO9LclkhK/62cY5wy8itnGS
	tTYPwWdlMWfd7X1BJGdkv+8yHZLEQyonrj9ILnQH1woQMpFcGAOVKrhj4DARj9+S7PFXPZrI8CasI
	MCTaYzH8scDmbooMb7Vr0DmIItLSPJh1w9/k8iiIY7RaYpGxD+MqYvalQjxeZFgzU1wfF0gIccWjB
	5zqwUn+E1doaEXSjmJrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjThJ-00000000rex-1kqN;
	Fri, 01 Jan 2027 03:52:57 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjThG-00000000reY-1KAW
	for kexec@lists.infradead.org;
	Fri, 01 Jan 2027 03:52:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798775571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=HxhbEZy41/nC5bKp9pBLShZXVWZP00HEMZGVazC78L2dL2bxRJjzJADM3hkXPKisrLkfLh
	qjY7dv7/XEmsPHZv0+4Yvx6ucXZFY+9kGJA0VPaEBcTi7RpejwmQyHQOTXPVpvZoHKIfeN
	4w03JCiktPEwR7phLwLFML6YDFqZMT4=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-446-DSCWWcVuMYuRM9zg_VNbnw-1; Fri, 1 Jan 2027 03:52:49 +0000
X-MC-Unique: DSCWWcVuMYuRM9zg_VNbnw-1
X-Mimecast-MFC-AGG-ID: DSCWWcVuMYuRM9zg_VNbnw_1798775568
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2b36c3b16so2469452b3a.1
        for <kexec@lists.infradead.org>; Thu, 31 Dec 2026 19:52:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775568; x=1799380368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
        b=ZTms6n2XDwifbiAQNKmNgBesBsRgpw1z+nNDaAVUmEXlsAPDBd2cxGSvAVTtz/baWK
         8oPfGpijKzGCqAp10GsLp34Lw62bJOKk6KQcruL/B0b7bbW/5ZJ3GHJRWxuemRzCJ4Tn
         QfvKvygj7A3BnpHPb4Pi+w7E5lZBqMD0EoyxMiGqs6GPPkD9u7aKTzf2c9NQQfLcgHYa
         eauy/RCcH5PMGdg3CZzaqjG5PXNGrLrzsI+WupH5XNQ1KX2+w8VkZIzd2eD+4dop5Dl5
         zQzzZ1YAO4NEixEiRs39qnculeXpCHX1Xetb9dPZ4lP/iFdjiApLcCe2KxrkrT8jsY4z
         yWOw==
X-Forwarded-Encrypted: i=1; AL+hErE0k2WNxTSGRePdr9jXRkLcjDDm6LI2B671DYSnlEo1e9EfuCAZzjzAC+qTLoOPEarfMQN+pQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHahoXtiNmuAD68Hq+V5zPFQ8lu/qyHFjbnDXQzZxasOjK58Z5a
	0uGUUCw5PER/G1SdTisiksP+1eM0gGCtFeotxkQrGqcAVxtQJX56vRu4JKKqGg78ucBKA3dPTf/
	9wmEyBZ6mCaxG8JctyzEVnWxDjyQolRECfuaVF2GDCNLZGH7/hNZmppVnogVFPQ==
X-Gm-Gg: AZFdTZfh811gQVHijhRGwpeQ+ius9oQluFHUwkyY0C54OlID3ll6zmBTJA3BxE3GQld
	cpS57ZjHI0/XONJWmAXavMxwAKMzGZs7TCAq4Xl5+lxFdEfbtqj4HnGfhpa1/s7XJakwhXF3JNn
	om/niywDMLunYrl+kwZRvJTvGQXbFo3FzVPfTYfetk4uwmkaQyEzey0+sRGlYFdurRzUgjxiWgH
	ujQD6FS4HxD2NyaTY90/IGnXs09f0Gk7eH/A+fypf0krr7HZDGGFMA4aNhkDDv94pyEdPU19wMM
	BOuU23VbpGKBs63aWbPcW/LfawOHdKTheIqlI02lKZp/59omFhV+EKRDyYSLpXW4ZsUbNugJ+ND
	psmMixdAChx1cK5AkEhEPTADgjnBZKXdsKSYg73tAobnQzX8aFCjyJ8jUyV8lI3Gu5NVFi7jcLm
	XsaFTSAGMMwdUffuvTesrkVjyOrRH1Zzr5pw69fArQ/Cwt0YKaTj96PA==
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556693b3a.10.1798775568387;
        Thu, 31 Dec 2026 19:52:48 -0800 (PST)
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556678b3a.10.1798775567964;
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm27507499b3a.41.2026.12.31.19.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Message-ID: <b3f4cc42-1452-4025-84e2-ee3bcce59b6a@redhat.com>
Date: Fri, 1 Jan 2027 09:22:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kGccVbG1GNzXH8Hlvblgvid7bsNcVAePHNaEZvpkhFk_1798775568
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_195254_437231_AFF0C9C6 
X-CRM114-Status: GOOD (  19.73  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..e6ccc66df002 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
phys_addr_t fdt_mem/fdt_len/bootmem_arr/bootmem_len are now
unconditionally declared, but with CONFIG_KEXEC_HANDOVER=n the
function returns early after fdt_delprop() without using them.
This triggers -Wunused-variable and wastes stack previously
elided by #ifdef. Move declarations after the IS_ENABLED() check
or add __maybe_unused.

> @@ -271,6 +270,9 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER))
> +		return 0;
> +
>  	if (!image->kho.fdt || !image->kho.bootmem)
>  		return 0;
>  
> @@ -288,7 +290,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Regards,
Mukesh Pilaniya


