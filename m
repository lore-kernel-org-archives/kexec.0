Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576F0606A32D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 10:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2P/WlVMc;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vq+KsfIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=; b=2P/WlVMcNov0Kx
	N2kENbu0axwKFAlxPe2KSAu10LLTrDpKGBL2dqtJlirSalxNllUzO6lZjC++9lgcOq+zcnsVTV+mx
	fenzpuWwLq+2urkD87hXVFIT2qyy0w0PtpemN/B6PPpYfmXV7hz5XaJX19RG3k2vVAjPuLu0tc+G8
	WHyXS1ZpC1/FoYveuHTSI6BZYahz71X+mSRDrSxMJUp9CRiSDimeZ8r1kR56OLXo4o0Q1vmYj+ooC
	blAEm1+8cuTLLFnrCDqJsU6XkKnhWmVbw7zALcEb4smhCd8KqqrtoUnda3Gl5PYnahOyqqdeFO+sl
	T7nQFA0/aYf8JFS44EUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaxK-0000000ERv9-1DJC;
	Thu, 10 Dec 2026 10:00:54 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaxH-0000000ERsv-3IMY
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 10:00:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=Vq+KsfIvujltdyP3JxFOLjBNpp19fpZ1Yij+nSEmmlZxVLYIL9/lof3Jz/N4BgxoZ/13/e
	ymYmkOHaAGnYsWBTY0YR+wF1vMMOzlJoD/YMahT+JdoU3MmxgONz3lhQTYU81wDpfsHgca
	N+1mY8aeGUQPIUCXAmur+fGfGnCFG8s=
X-MC-Rep: binary re single
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-215-NOw9UnPNPD2xbp4M_RQkyQ-1; Thu, 10 Dec 2026 10:00:47 +0000
X-MC-Unique: NOw9UnPNPD2xbp4M_RQkyQ-1
X-Mimecast-MFC-AGG-ID: NOw9UnPNPD2xbp4M_RQkyQ_1796896847
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso513618a91.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 02:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896846; x=1797501646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
        b=17sziEYiaJdJEa7DSaqGoVr/98B8yKVQ84hkWyWbwAezVDGrBtmBDqGtUyZVrWfEuF
         p9Yrw9tcHsKR/TWcX4WvSmgUiYWevseTxRyhvfpc/XylybxvHmZX1yWVEFm3QfLq8nxD
         S8kIeDGIAyQqXq5cssQbcLiuquE+MIwXjOFfa+aK/z51eUDiXqoPieH1QDP67SNcX7Zg
         UFt2y/xrkVNV3I1LqRgJS97G/30Qq3kI63oUsy6FuzrXT6z4rqph15zcylv1BcV5xfzd
         CHgmV3zLpoN9eCwzCwD3zgzgGjY9ASWCw9hswFwZXVkLe5thBV0095IlE3UY0H3vEP7V
         swdQ==
X-Forwarded-Encrypted: i=1; AL+hErGxzrowSuF8OlOv95imSjaqq8wUdrzgYLQwvPLhKp/olOfKVc8Sp/or51tAOdQjBG1vr763kg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGgTIfHDHWML18IX/NChDfvLukvD4LQBnL6TxMP94ShCuhIzGD
	dM99I1JOKYidQhRav5TKyM1JFOkxYsbQpJ/LQSPZBQbh9QSWTB2Ki9WBk417MQ5j35Pov9UCUcR
	3M9RTck69o+SSjMp7+xBLDcnz/DDBCwYAT8a4DKKgx0jYwj88INfOyLuxLyzBZQ==
X-Gm-Gg: AZFdTZf/Zdt0zg9SK8nUxE9yYDM2by3BPQD96sotQ66TQn8pLSlQJczV1XziXJm7qcq
	e+dE++tPqld2ic6lhZkDaNAaj2zGKi13Jf794BBalR0D4lkyXILrKT62Mcb4brMosFvqE7nE2QU
	n1SEmeev6gclGvuQF92oMRGUZ1NPeDCkKkzZzoKtjEmT0rg7BITiimG4T+zdjNMfhCp7Sn6xpPV
	MzvlBedJuHW8VEySrdK1E0npYWKtbS5KZ/v9XX/Vi3jujPmqQLdC0+nervt/QSAnQZTdMDoCwjt
	jKz0OFlWUB3NAWnvQWKbeHZx/03Og4fh0pCRaudBW6uc3pDTorgQa1pOCgLgD3PP6jCbA4yUL5J
	CtGVz0YwLm+XiQESaysTVh1fVALdhOd8LPxbBwQd2bjW+yDE1mPqvJpk9Cc/TC6jXk2nw
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942685a91.31.1796896846516;
        Thu, 10 Dec 2026 02:00:46 -0800 (PST)
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942645a91.31.1796896845955;
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm3527151b3a.48.2026.12.10.02.00.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Message-ID: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Date: Thu, 10 Dec 2026 15:30:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axmSHD658nhKrC8r@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AxWr_VycPL34Q--p_Uhfmk2jvb_8j2b8WukidD58_Zk_1796896847
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020051_901598_A65671A3 
X-CRM114-Status: GOOD (  15.78  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On 09/12/26 11:08 pm, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> The panic quoted in the changelog is a latent NULL deref in KHO's
>> error path, not a direct memtest fault. kho_memory_init_early() leaves
>> kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>> free_area_init() then calls kho_bootmem_overlap(), which dereferences
>> kho_bootmem[i].
> 
> Yes, you're right that the panic itself comes from the error path. That's
> fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
> series [0], which sets kho_bootmem before anything in
> kho_memory_init_early() can fail.
I hadn't checked your other patch at the time. Feel free to use
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> 
>> So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>> NULL check in kho_bootmem_overlap() alone is not enough because it
>> leaves a stale count behind.
> 
> I still don't think that's enough :-) By the time kho_memory_init_early()
> runs, memtest has already overwritten the memory the previous kernel
> preserved, including the handover FDT. So we should still make them not
> selectable together, especially given that memtest= may be carried over
> from the previous cmdline innocently.
> 
> So unless you have any objections, I think this should still go out, just
> without the NULL dereference in the commit message, if that sounds good?
> 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name

-- 
Regards,
Mukesh Pilaniya


