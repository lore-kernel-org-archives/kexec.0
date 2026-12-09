Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43972606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 18:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xzGg5TGS;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CLl3X7Ah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=; b=xzGg5TGSJ9phdvGvF6/wHpSnEn
	R0N7akIQ2lSDr2sPSWczuPK0dh+BRK7QPkP4j/+frPB+iJ1wLfj6NA/aEhTbwL/X61AUDFHzvSYy0
	1RwfVNJ5syOSaINBDzs26YWgSNTXwp11GEVm8zR6MOrDOLEGWQA6RQ8vrrzQKZdw35Xd7rmli5x9H
	ey5gUj/15sDfcPPcP4cX6/zXQo6g4pA6mDo/Y155hvUv/Dpj4kHV/yfkCgfjGdpQTJ9EzPmavhU+M
	DkuAzimgOnIWp0ORMO51hx+I054feiBot/ttP5rsFvs93SU/jpwuIsKZ/zFsnXAcCojwQV6JblOjM
	sQY8iZbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMNo-0000000Cxxf-3rpO;
	Wed, 09 Dec 2026 18:27:16 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMNm-0000000Cxwt-0KwO
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 18:27:15 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b4e04eda5aso10412957b3.1
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 10:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840833; x=1797445633; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
        b=CLl3X7AhNuVe4e+cZbD3IZuIccgg5BHbBSb6cRmdjUgMX6CI8bdHq+LK6CZQuQFE5Z
         VSyJHmW0OVyj7eiRC4aaAdB0HD5TUIo2o4sYrRnzFLRCCyU2QBXJ73JGSmqk9OFkGnZ4
         C4QR09TpQf9VurBPuKh3Q9NHcQnTSJXNc41Pw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840833; x=1797445633;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
        b=xrir2keeoZ0E4X5Hnfk7eH6lstTbZcUpW0R61frxkN5UUR99LHaQHXh0kLhBaE0iXV
         Mkrf9QiNHCrgguPi+l8QHHy1h8SzAcOfNqmK6Bgk6L1l64pNQEuBH98S8EYqoIRkkdbs
         uu1u0XD92q+TJX6UCs49x9fyKNCA+qZgCI7fuXghNZ5CCkpGJeNFuGD2/zYCCPB/8IJp
         Tx5S1r1ZGMiR/49aUTV7rA8io5KjEbLcNJQtlLpqx2Dzh2Ky1ggA/JbHFCgteZogAiq6
         R20UHX890B6bexP/Y7WIf8sPFJHoCMReXaPvTHg4unuzlaZUiRbvYMor6rLo0pCIuhPG
         WXsg==
X-Forwarded-Encrypted: i=1; AL+hErG95sLZwWgyyIdxe5j9rmCLVpY5XdCWL3j40KHud4hRlPx21ThOtD4VCEdMlWd382EkP627TA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8wwchCSd36JD4iKW18bSs4Rb8tNEcyZm6NFsROkQGFecRiZ6cU
	1y9DE8kEKqzwFN+kqNiJnNQXxBWmXZRmPW3x5PWTPkHdyZbUWcslMBcTA7eNqjJdk2M=
X-Gm-Gg: AZFdTZdjrh6TDwP9APr2gHje9vKhDd4Gb5bGx49pKU+aM4hGrWIgU5LL+2EbLSPmtG0
	BvA8F+YusdIqVdDIZhlHbLfG3r55tNXc/oz5qesPd9zWI8WiK+OFFxxAGnl7uWb7uWZEo6wr5Xn
	789pWojSkYyeWUOT9mPT6gx/+TBBBvv4I6d4cITnj+gustuaI7CXqQhMFrmFTTRL6+X/dRGDfZw
	SVf9Qdba0MLh5JterOypUZdDDwsRKmyVyE4mv0LE4Li+iodrNzmaTP9pcFZO1cJADbdhtZPlFrJ
	DH46DxNAg8swLn2+gjvGoO5WuKOUPFYba7vz34hB7Kk9GmEoXhqk60MmDhJdhsLxmavo75giMh5
	7+NjYRBuMK8tzNaBDXGFV+tlQljYwteTldQagIAYwqUw0B8YCrPuAfHoS/0kaOX8z/LhwAvaugF
	bd9y752kHqiEqyGuk+NujlNnUg4cMoS4KSbzf5VTDx702qRgtoYNyaqUNJAT4MEJ1i6Wo3EVR6u
	2MN8b4xMgvOEm5p7xAc9I+MS2kY4OEtg1CQ5I297selX3pRT7mpLU7JdghleGO85AT5Us6A8l14
	0QTJtB+hKid+Zz/qum3oz+uJWvVKZ+pidb2fMhswkf11kddPWefkrR1LQsPn5/kO9P0gzzXQi/e
	8tBBwxcDGwL1VjLMffgEiuCB46hjE7Zdm1MXg0+FgMTy2tci5uveOK8MFUtKFXQNIjMUWGahYW8
	47n6dE0Ij9YKouacfb+YG+rAYFUfHeWbWBYYZ1C7BpQq0ssy4IN8s102a/ptmf1qIYjAWNiUtXU
	rQNW0V2+PtyCuEgQ1A=
X-Received: by 2002:a05:690e:1408:b0:67d:a7fe:a90a with SMTP id 956f58d0204a3-6802db505d6mr2340977d50.79.1796840832915;
        Wed, 09 Dec 2026 10:27:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b06sm1698136d50.15.2026.12.09.10.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:27:11 -0800 (PST)
Date: Wed, 09 Dec 2026 13:27:10 -0500
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
 sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
In-Reply-To: <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
Message-ID: <axmdfizO_6qL_Hgy@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_102714_145927_1332D3BF 
X-CRM114-Status: GOOD (  12.00  )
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

Hi David,

David Hildenbrand (Arm) writes:
>It's absolutely disgusting to leak these KHO details all over the place.

I think that's fair enough. I have also been having similar thoughts when
working on the other issue with memtest= [0].

As an experiment I made for_each_free_mem_range() have the same logic as
memblock wrt what it will and won't allocate. I think that would fix both
this and the issue in the other patch I posted (although
calc_nr_kernel_pages() still wants to count everything, so it would need a
way to ask for that).

Mike, would you be open to something like that?

For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
allocate its area with the HugeTLB memblock allocator and hand it to CMA as
an already reserved area, which I think is what Mike had in mind in [1].
Does that sound reasonable?

However more generally, that only stops the NOPRSRV-only mode in memblock
from spreading, though. From reading some archaeology, reserving aound the
preserved memory early (so that memblock needs no mode by the time hugetlb
allocates) was one of the options when discovery was added [2], and in the
end flagging the free blocks was considered the lesser headache.

In general I'd love to hear more of your thoughts. I have a lot of interest
in improving code and semantics interaction between KHO and mm in general
:-)

Thanks!

Chris

[0]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/ahyAhyVGzXdrigIw@kernel.org
[2]: https://lore.kernel.org/r/agmS5yZRflzN1M8U@kernel.org

