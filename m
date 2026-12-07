Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88CE606A31D
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 14:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KPBQ3VFf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWHNRSuZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=; b=KPBQ3VFfzklVpPp9imUFDrcVqk
	TlXnnOKNepg+BPZn6KYnZlbPVBsrcvtlO3tQATwTrqiRvlLpLo0xwPRqaPcU0HmhWrea9g4OKJUOw
	iCqr00jMpCCWzJt5qKFK9E9sGpEcepb4MZWK5sbPIj0A6w4BPiIltJHtgwN4D1g0ew+gThLGBEhjG
	DJ8vwcrfMGRbcx7JyYNv4mOgsGAvVNq8kgICIgFHs7AsAoLNHyyP9dilWkDxxbTP6fNRx15+drgdq
	CjHZw/4dZznMb8cAe5ruJaweYz329bDo63KBoY31I7HzhWQCwzuZ7mk21+j80KclopV6OF0zjZ5Ct
	Ua4ZQm5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZwX-000000062Fu-0RQH;
	Mon, 07 Dec 2026 14:43:53 +0000
Received: from mail-pj1-x1045.google.com ([2607:f8b0:4864:20::1045])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZwU-000000062Eh-03UG
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 14:43:51 +0000
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso3085787a91.2
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654627; x=1797259427; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
        b=CWHNRSuZHAe0VqQ/w4RS52CEIEW84vcLOHgN2ThHVeL/ukbkbEF8MVA1cMQUz2RGEL
         SNOWvvy0s3WzGa60CFDpenMU+IqL92IwrRaAvOgl+wfm8HFQ/pXNjRKxzR/LLgX3J2eF
         VkYJNs5KuzUoAB7FCXhD4tKE0AhAyFURjXtBhCH2boMDTbNswURHTOZYtnnT0V2vvRIQ
         UcB7mBIry2YUz3FEfcw2f1M6Va66szHDzWJcwz5BVWBZM/U9n4bG5BUeWuQ9EDknK2cR
         jwd3fOIpIyju6zLD6Jlf5D2SeIWUTjFvLuO4PkPbHOGJ8r7ZQ6T4HbRvNp5ExgZELX5y
         t64A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654627; x=1797259427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
        b=G3CldKKrAyQYELGxmGnn0hAMtGcADZggwriQwTW/8AUFo1XoURCb+FJ9R9MampHV/d
         ZntqIbEAVXhBW81IXbkMomuIJHf8/1iHE3FvS0j6TERtMR3fdaOC1EDIDEkO43eHjQaf
         R/XFhZpZIvAS39ItJBGZdH2Z5NNMmJ1MsIlwr4IuxnOfRLhkGhxdCLP4OdAYP739f33a
         UmLg0k6czYOju3yWWU72i0Zcl1BMnICKzNkDBTlzYLyTkh//MIzgPRvdKHwqfgKPzdjX
         SX+e2MIOiaqeDUy/sYDIlSDh9TXOyAHrJlOq2gSOIdObCaFAXOjfpVaa4fouKJJ+j6Uv
         qEmw==
X-Forwarded-Encrypted: i=1; AL+hErHVxOP+suZKxmTQaUesSEyVye6wTLf5Av792/lw7J0tj7HUYv4nDZIF8+L7MeELEUdsU1l6dg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFTyGUSqEi583yIQEMgJJ+cT+GTC+Hrp2cXVzGdYeyghlXjUH70
	Wqx7g4sm32xxih2OQ9JqMzeUd/oMM4i2QPbkf7tSqmJLFD97PWnUe+gFMhh97L9UlD+KvxfA7O2
	mFefUeWL+ioWuGrKnEDxMXU6LFg==
X-Received: from pjbdj16.prod.google.com ([2002:a17:90a:d2d0:b0:3b4:1549:36a6])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1e42:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b5e06538b0mr9493334a91.32.1796654627340;
 Mon, 07 Dec 2026 06:43:47 -0800 (PST)
Date: Mon,  7 Dec 2026 14:43:40 +0000
In-Reply-To: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1796592593.git.chris@chrisdown.name> <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144342.2088734-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range search
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, Tarun Sahu <tarunsahu@google.com>, 
	Samiullah Khawaja <skhawaja@google.com>, Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com, 
	linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_064350_069324_0723C9BB 
X-CRM114-Status: UNSURE (   6.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thank you for picking this up and keeping the authorship credit.
The change matches what I had after addressing your comments. Happy for
you to carry it in this series.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>

Thanks,
Suseendran

