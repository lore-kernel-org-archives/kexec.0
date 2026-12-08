Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBB0606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fYIlip6H;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uW+8Ehhl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=; b=fYIlip6Hzmhdkg48qpP4C8ZeKB
	yXhgV1obR2qm8UdJ8i3Y842aM4Rgl0cdSqKOyQP6LK9TjhpXBiJmEm9BASB+MY1fdHOL762kwgn9x
	VvVgKzWjNRlnVYJpytbgl5E9emNQ+X9w0UgSeglGvagEIVE6Jjl3i+Vc8Yfpnhn6YW1wE3W0oIP2q
	9ZmVVwE6qM49o7KNQb0lD7v1Uu3edmybNYQrpv+g6KFcwXhvNG9tzSuBzKRLicyXjhbkosbH3CGyL
	vbM1wveYJ78MOChxceKwT1+WL1OwQ8KNDenC5SxX84tpUkQ1tj+tvpQYDiId6pMujvrZYYirP55LQ
	8/SE18Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2TL-0000000AMxQ-2HxU;
	Tue, 08 Dec 2026 21:11:39 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2SZ-0000000AMhg-2IjC
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:10:58 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b4fb5d96b3so3398317b3.1
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764250; x=1797369050; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
        b=uW+8Ehhl/Wsw5ikZOXC0YIIgdjtZKhi0YjQCEf/flkEq4iuhAGODSJXQ4sA+2zCh+m
         25f0neKnMyd4ikl9CmD/tXOfcLAcfLM7PrN4dVMnJH3sGVEJCpMdyXhlszEm3PzTYFH7
         bOQf8glcDzrV+SodaOlcZZ2EUzDdIbY04CgWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764250; x=1797369050;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
        b=BEIGNdSfa44ChcN7dnTPiYFJLkSxYdkwtajta/MgB2nQb6bqOXLl5Zuf9a/P2/odXG
         iESnCXT8H0Vp0h9eAVEdwNqsSy4hwff/JBfRCfHYsS3SRC6IvYIbv/NucN+i37xR3VBW
         lo2x6Q5Pm4dKM231eNEwBXWQEDp3/SIDJoHwJFnFYozpj894Mwlh5jcX3kdgGBvS6KZG
         FUju7JQSBy65kHE4PgiTCakIayozkKeIKSScoH5i+e6Wxd/vfQdvLsI3DAPYrfrGpdQs
         srIBn1XliDLuAcC72khZWC0AA5UPX25+wodR+8Npuw3fIm10R80SbQozQw00WpGisQoO
         z8sQ==
X-Forwarded-Encrypted: i=1; AL+hErHLLQHU63Cs9XOfi8oooHyXvNo1SQ/92F2w7j3Bpr68y0dn4BazdOiXvV+RXHgNZIOXkpn2aQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGvn2BsJnDsRchH3icb6i1ad4ZsPgvpwuHuXM6ul22gZq4qSz+H
	Az74T0VMgFmfsamATh2PHNUhIq4wfQWpn2oqmcEDYF9OQjqAnqIuGVNoAj/GHOlMGcY=
X-Gm-Gg: AZFdTZfZPxN8J9CAMv4ZpMsV6hzCapiAJWq5hkSph9m3+hRoHbG9fvlEYHaRxljUXAg
	97l9mf1kuG+QCHsIPWC/BbI2Em3vOLOwqE0rPHLjFsogZYWbCGOunKbWSqWDp8BifrY0ix0BYcB
	CjMH9HaYga8qfjb+VosvuVJA4c9gtlIqTTdJMhBLQ2mnh2+z+6eRjK67ZmloVtxDvl65hsh/DHI
	wNzt1vD/gYjbTxoi0QvRxyJZ3BFqmficE01YgHxP1es/dMAmv+Ce7XGqMvDwLba10AxbIAKKIbq
	9r2ge1+yedhvK6kzaw/VsDAItfNxBqqpk43/SVVawtF0C5cez/gBa5+I5mwFjuz7/vBpDeYbzuN
	BzonUZOkn+HIfk4iyY9JI04HxZ/0UdV49uUPtY7/l5v/+6gIymxyh0esLAN0q5qQd0XFnDz/sFK
	Xb3wwSxCxqZL3IrgEQeJRuoaNf6xA0cr3oD7kG1P17DUKHbX+e8GxI1CT54RPfY3OAtBL3uKBC7
	n9jv5FgVBdRDIzefMg57wpW17TX7KLMxSxvrHB9Y0Jkykhlj9I+MUWgfJRccxlFVb0c88bQHq+H
	ftUump5mOe83JV2mHal5Wzyag1OrM6qhsDgVh5g+Oor7TB4rkj2KRxrtPql0WSdVtigJPEoK4vr
	LNdOAteLIvSditL59EgYIjwk/CWZaUdLEiDNQWqpUOMw6o3WUnNXUtH17N0ucugtKfaCLIBOxZN
	Wgus9OZ7N+nLa6rpcCVPmYRzwqYyrUfj6OS2mzCeo1W6CYOmmBYKi+nhHPBKeUx/036fiMggHAQ
	5xnzpBrxfo4Rg8wdV0=
X-Received: by 2002:a05:690c:7:b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b7359da07bmr2765947b3.9.1796764249647;
        Tue, 08 Dec 2026 13:10:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736827f58sm1192617b3.44.2026.12.08.13.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:48 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:47 -0500
Message-ID: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 0/3] kho: exclude hugetlb_cma areas from bootmem size
 calculation
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131051_623112_0A018010 
X-CRM114-Status: GOOD (  11.58  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO sizes bootmem from what the kernel has allocated from memblock.
Importantly right now hugetlb_cma areas count towards that. With "kho: fix
bootmem sizing" from linux-next, every GiB of hugetlb_cma adds 2 GiB of
bootmem, which can only be used for movable allocations. In Meta production
the hosts we want KHO on all boot with hugetlb_cma=6G or more, and on such
hosts that is about 12 GiB of bootmem.

Boot time HugeTLB pages has had similar issues until fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation"), and this does
materially the same for hugetlb_cma. Patch 2 adds
memblock_phys_alloc_hugetlb(), which takes an alignment and a range and
returns a physical address, with memblock_alloc_hugetlb() as a wrapper
around it. Patch 3 makes CMA allocate the hugetlb_cma area with it. KHO
already subtracts such memory, so the end result is that the next kernel's
area stays out of bootmem.

Patch 1 is a partial extraction of Suseendran's patch [0] which is needed
by the rest of the series. It is needed because, after a KHO kexec, the
multi-range fallback can build the area over preserved memory, and with
patch 3 more next kernels get to that fallback. The 4G part of his patch
was fixed separately in mm-new [1].

This is based on mm-new for "mm/cma: simplify
cma_declare_contiguous_multi()". The numbers in patch 3 are with the
liveupdate tree's next branch merged in, since they need "kho: fix bootmem
sizing".

v2:

- Fix what patch 3 says about sizing the multi-range fallback's ranges
  (Sashiko)
- Fix the number of retries given in patch 2 (Sashiko)

v1: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com
[1]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

Chris Down (2):
  memblock: add memblock_phys_alloc_hugetlb()
  mm/cma: keep hugetlb_cma areas out of KHO bootmem

Suseendran Bhaskaran (1):
  mm/cma: honour memblock flags in multi-range search

 include/linux/memblock.h |  4 +++
 mm/cma.c                 | 59 ++++++++++++++++++++++++--------
 mm/memblock.c            | 72 +++++++++++++++++++++++++++++-----------
 mm/mm_init.h             |  2 ++
 4 files changed, 105 insertions(+), 32 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1


