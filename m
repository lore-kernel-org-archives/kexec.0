Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134FD606A334
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 17:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUW0BxpD;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rW3b6t3d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=; b=dUW0BxpDzbJ3MueIb1l3eAQXAj
	7lDwjtTYDnBXD99DTq+sEwO3Oz3a02OBXtJPrNyP2qPtucTdOPOcidPo7WE6Ew2oE/EsxXYEDtcyA
	06lX/UZW+0nVsSKO1Qi/QExsajTKPdcrkfLmkJuL54XppfFgp+z9HpUGtEembJZkfo8jPLOoO+YCR
	IQNmJLTAsrKKMbl5aLzMVNBIG+SEs20MY/fyeZbrsTwHI7WzPh2Py6zfMsH4x1u/0Nuk0RveCLuZ3
	seIggZKZ2JpidBHNGCamlS7qtwG/f6nHzUSU2QsIJcjN5/X+rGufD7l0UOgo5VTn/BB+dWH2fWQMN
	XZnfReDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLcn-0000000CsKv-43aV;
	Wed, 09 Dec 2026 17:38:41 +0000
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLcl-0000000CsK9-1VTu
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 17:38:40 +0000
Received: by mail-yx1-xb136.google.com with SMTP id 956f58d0204a3-67921b515a7so1135151d50.2
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 09:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837918; x=1797442718; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=rW3b6t3drwxlayO8F8+MGoWTL9Qgnyj3JEgyh6imF9+Aw87xkC5Ex5rNHVnctfxmMo
         1McaQUgYcimPOY+r/Gba/950wFlgQ/ZWod5lhJDHf8iFHfAABaLcSs4d8uYeTy1Sbqfn
         9r9u5SSpsefj9iJLnPHN/cVZfH0G5So5aozJo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837918; x=1797442718;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=J9ZLcknnRVAXPh+fJVAWb2yZ3uoFHq/lAN3OWzDX2+Wy3OPfVR1CpQn3lBm33cEPgE
         wUaVU4J7KFCCSUcVUiZf1SFp/BNiOMdl1te3w9B89IUyp1PWKa9JqGuis11o31xerysh
         aENLlxjLBOdzS/XfIlWR1ONayBqUD2MdSDTnO/oQcXN43hhEhkaiOBZhYx2yh3oi9Jhj
         rwBQPTsyet8qEM9Mz4hkGDwCDa9WHMs7iisMIwEO2YS76kE557RVhIzCgX5L0s3iK5T/
         rVoZcf0TttniEa9qUEJFfgHMnhybXOKSMv+8C2zq37RS1mfiLTQWTKMTB+d27SVRUXzN
         hJYQ==
X-Forwarded-Encrypted: i=1; AL+hErE5gTsmZBc1E/WJGD+er38vCqlotfi+hYAhJvRg+wyy3foLUqcc7S3NTQ/+d5dxM7RxSewgig==@lists.infradead.org
X-Gm-Message-State: APuU4Z+aIjCuyTs29DbLZb8svJbUzPIps+8NBoh0/rGZhhUe1TRIpqqD
	J9wPuwJkKF8gzzQYjwLUOsJwoVufIyvwDLjL3jUMRr1OKb/0jAABAh33nbNvARQfIiQ=
X-Gm-Gg: AZFdTZcN4B0TUL7nSepIx7zmJ5f3Adl2SqLiOgzbvYpJ7gHPJqCqHN4m6q3DbpPUhR1
	LjYu3g38MSFJYpd5vm/u0bgaVsLjfLx0pPqZSdupEejTpNsKooRV5/Nl2JMnKKbRh7mKR6fmSUQ
	H2Bq9J1e7gKBTZuKyZZx6xJYsLZXe9z9Mw1xIk3Clz1f7iq9SFz8w0NgOD7hfo8UwHRnF34RTa7
	aufgFhcfAgUc9o2Y+9aqqevB6dso5kukDSphcAPZZ12dbGvTgO3Fz7hldgykjnZlsSD3OuvDwAG
	D6F9jjxIp44jm43+56Nb8D/XIQlltp/+MO8uPUltzjkOKi+s/WqjGcLy7lY4hVdueI+nt5/43z0
	gTb86IQRV3BcIOOgbupclV0Ncmsd8WdIOV6vNrP0p5brMUpOjuCikt1TBGoCUbcNUTyfSkeZ28M
	4XUrTnrmxVhwJrQmTwsVyXkpU7fGYIsHMMAZaG8LA3cC4UAgGwmKujPSiPFtIjiSXxEGzVnvzOq
	SoVjz3Z+JALDHbFhWJODZiaqh94c4rUGvytO/ecKq9+Vk7rkXx8HDRPhqgRWGh2YQ33ISaNNghK
	rAGUkbuS3OFS0mQT8YdbC569/YAzH08mu+9Ya3220bc2BoIfkdyGhUnm+Y/mVCZ2dVW8eayTVq7
	EdD25m/JsDMh6/HpL3A1GVAw8wZcGXvNJNT2jGeTvmVMVNWqnNWWTW9uSKRpmSXMpJ376lKF5P0
	qWcCKU0TU+SHpyVoAWdvNHWs7r1HQXWxzjFqy3WfLd5x5jlvQ+X5wrdNNdRZ+BF6LXNRdQkJtgV
	RPBWg2U4+h/PrAAyxM=
X-Received: by 2002:a05:690e:484d:b0:67c:2350:fa6 with SMTP id 956f58d0204a3-6802db16fd4mr889240d50.47.1796837918098;
        Wed, 09 Dec 2026 09:38:38 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b83sm1581336d50.16.2026.12.09.09.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:38:37 -0800 (PST)
Date: Wed, 09 Dec 2026 12:38:36 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Message-ID: <axmSHD658nhKrC8r@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093839_403756_86968B6F 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>The panic quoted in the changelog is a latent NULL deref in KHO's
>error path, not a direct memtest fault. kho_memory_init_early() leaves
>kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>free_area_init() then calls kho_bootmem_overlap(), which dereferences
>kho_bootmem[i].

Yes, you're right that the panic itself comes from the error path. That's
fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
series [0], which sets kho_bootmem before anything in
kho_memory_init_early() can fail.

>So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>NULL check in kho_bootmem_overlap() alone is not enough because it
>leaves a stale count behind.

I still don't think that's enough :-) By the time kho_memory_init_early()
runs, memtest has already overwritten the memory the previous kernel
preserved, including the handover FDT. So we should still make them not
selectable together, especially given that memtest= may be carried over
from the previous cmdline innocently.

So unless you have any objections, I think this should still go out, just
without the NULL dereference in the commit message, if that sounds good?

Thanks!

Chris

[0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name

