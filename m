Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367BC606A31D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 16:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0dz9ZLU1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4qOoPRu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=; b=0dz9ZLU1jXoCmu
	oOQ7Zh1eWsR/dRAzXcwz9llIQfmV7GbyVp/Zc3abg0M8KX2aTL9IjimKWv6vruQ8qrB4ly14czNFq
	usD8n2SYE9mieNHW5aMwCCHn4AK0qM7o4pNP7+fdJQy+ue+km7p58BDeRlED0NmCfvIHACrtHsTgv
	Grvn0OcnX2fvrsr2t/fBHrussOKQGRhv2G257k+ikUVW1n9qxGb1nsH/LloHMflrxRKKVZ8wA+8Q6
	kZPlgIi8AmvB1OGNIM8KZCy49nF9236RQ7WhEvoZf0F1tKOl5K5p/oo8a/ua23X+SNKfBIS3Q09zm
	u3ve/4qZj68Df/AJY5xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgw9-0000000FwaB-2xZc;
	Thu, 10 Dec 2026 16:24:05 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgw6-0000000FwZA-3wGL
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 16:24:04 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-54492d8a988so293331cf.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 08:24:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919840; cv=none;
        d=google.com; s=arc-20260327;
        b=PUaeWf+Z+DbC7dueorMbjuEf2vLhRVvA5JUywu/FoYFBzzVqXHynpu/8tgfEnP93bP
         5ECjU3yFcGcnxblOGYip5SbDy6TwxIUEpGq4YYFFlwVuUMyGKPbUY6Py8RnK2TojH3Od
         X0gTTk7cGKRrgUf2QnlY1rJz269CA6UEuL8HmycG+etuzPJD6Cvm3AoSScQUOf473p0Z
         VYSSfqK3z4Bgli9EJvA6WIUJ/SPsGH2VN110rBjaL6/51aSEjZ1WXOfC+NahfKRYZxRG
         cSdJUJ2j/LKlsicWj0+Z3NP7MrWyjRyFBnPX33dD+/qsJ7rhxDWvbxVreDulZczIq5w4
         /bOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        fh=CNwuj3b/SOduStdS1DldL98tfA8BNzsFYA3tXDgv/0s=;
        b=r3U5B9pcx1n/vD4kRZlT4a6D7C+hWEUBxS3xQwcjRnHh343ZPV7vCF7zffV1i9EISW
         CyK30rrvLRDDiEnmBUohIR7EDRvKX7lFrZ6Z538pxKe/nu6ZmM2JpkRH6mQQwIrHTQ75
         ayJfeVxZARIIW0pc9iTv5thWaYm0SJ4msaSO38Ri51maMI+eQ5sJNwjunYDJJVhl5lkt
         KxpqGvpbfNEBZqklhA6G5nS/u6DVM9gM5sCM91Ey1SZE/NLehdq5V8c1zSg/EChmjiR/
         XvOEdlPGcSTNtybuqMlFWfDArBy8f7kr0e6gy1sS50FKTKrmHQpC+ohjQpy/Rj82XRQM
         2cTw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796919840; x=1797524640; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        b=R4qOoPRuojAj+BUbMT2IlVdTlL1Gzl0QHVQnBaDFP0jvmyLDe5tqfLAs33K6Vql5Tf
         kiEYXjwCof9xsOzRztz142jsX2UWWCjnMhbMrSV5gNNrrNZp0JmHBUttBS39bNX3l332
         SzRdMcKblVdCEJav0FrGFSgQJD5uEKofBHflmmEoTusmSsvvHtwsCKSQvdN7J3mprwVq
         4KC2/liTF+3xgf6Dff+N4OWWz1QjwSnhbpF5WdjMEhmMJsSFmfFIuCAVW+1RC7rLilwG
         JseqgWA8oVkhTk5g9KGfJVtOhQEbUyEITPz9mlOrEGAXsIuKKU7TjZihfyJne1pAv54A
         3itQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919840; x=1797524640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        b=1yjENoBEnFQrD4iogx9USoo6ZUs5P1U1uzaES4hQxeTeyWEbXaM2dGhMpcc5o9Q6sO
         ENssAk8WKHDX+bTkkbxDR2ZSkkl5n0w3ixHQXqWUUOYqLD/vsUaYxCP9Dt6W8i1qQj4U
         NQpQgxYn00gJ3P7CteTKJLLpwlULFtfqw81/c7VVot8kagH1N3UMNzoXt/+TfhGDitnC
         sHUj2PCn+AhTfoKLAd8MvN/BVYeN1a0KQ1OiUY6HG7UpahNZi42Oo7VsiXFszm4cYq/w
         ifrgQRD7cRg0GITw6G0LEZ55Hu/DYG+ybM/s198sYLHT6cW672liHsIcuqflJIV+mE3U
         0lGA==
X-Forwarded-Encrypted: i=1; AL+hErHch5sfw/hIgK9nqX1iHwRlrSM/GTpHA2v/7xrF9ceGJDSLaW56PSG80Qy3zuybKElj1NRuvw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8wQCxgPlrqE0pNv4cPY2fT2tk8mWMV0tPQeoAWlwVsAzoL81Lb
	DiYDU+NNy4sZxi/6OYcquqvkd8LVvserhVMij6lyCpiwyyR7r5fUAgHLG0I0nlJuKIBNKFzlxL3
	Yr5l2ShFAR9Say+qQkWxQbIK75PTxHU7teWIttfPF
X-Gm-Gg: AZFdTZfE1qcgGQb9LR4XUemKxZLy3rVbCWO9t8JU82wz4srGzE7f4Ye/i/46+sA+meM
	sE5SZ9roTKzLefxRnJVau51HwwHxIOCKoqFUNQzyTDse29Dwjsw/g3HlPYOUhPYabIYsXEjKARF
	pD0ZOF4sooeIGDKlkO2gzYCz8fgUG4rCm9TBXNpB8kitzNe1Andc9Xqo8YmYiCrLkZfon0qoPfp
	5iWGmxlZw+/fS2IE8HAqu55bmfEz5lR0RyQI5G/K/BlJfrRec3fwkkB4TntjlaPd4MkCRh9HpmA
	Czc2PNrp7xMPRvn/nAEiY0tik7FUtNbA+S1cDDOdKEmAIbTDUyGwdQBovp/lvYDpVHdWVTEXnBN
	nkTAL5f5niOTG71Bv0Hgg/Cx6aEMUGKlZUbT9EWxToficQl0rSwJgBLRd2mPnjD8Z/taC5d+u/Q
	ykqOSvKL7MsCq0nszFuui81fuvBYnPg/4bjHBkopSkaDgXSqxwWcYIZSbidvFyMMEpsz1W7g==
X-Received: by 2002:a05:622a:4813:b0:55e:36a1:3b1 with SMTP id
 d75a77b69052e-55e8c145018mr10863211cf.17.1796919839662; Thu, 10 Dec 2026
 08:23:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com> <axq9PthA3hlN6G3V@tiehlicka>
 <axrLO5LMv8ayfgR5@kernel.org> <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
In-Reply-To: <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:23:48 -0800
X-Gm-Features: Aa3M54rG5kUOTe-ra8VxIsWCc6xQVgXMZYP-F7ggOKbmhZuy6tWOcPd03Lg7tTo
Message-ID: <CAJuCfpHHkf5qHkgvfFnYnYOz_xzGRFVXWe5Y1p8gapcHNzBCeA@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: Zi Yan <ziy@nvidia.com>
Cc: Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, tarunsahu@google.com, 
	linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_082402_988775_B2BD0F88 
X-CRM114-Status: GOOD (  31.09  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:01=E2=80=AFAM Zi Yan <ziy@nvidia.com> wrote:
>
> On 10 Dec 2026, at 10:54, Mike Rapoport wrote:
>
> > On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
> >> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> >>> Michal Hocko <mhocko@suse.com> writes:
> >>>
> >>> Hi Michal,
> >>>
> >>> I have tried responding to your both comments in one big comment belo=
w.
> >>> Please take a look.
> >>>
> >>>> Sorry for cutting your message somehow aggressively but I suspect th=
at
> >>>> with the current CMA semantics there is not really much you can do a=
bout
> >>>> your problem. You have reservations and expect you size them to your
> >>>> known users. From that POV you are effectively creating a restricted
> >>>> resource (similar to 32b low/high mem situation). You can (ab)use CM=
A
> >>>> ranges for movable allocations as an optimization but at the end of =
the
> >>>> day those need to be migrateable away to preserve the original inten=
tion
> >>>> for the CMA.
> >>>>
> >>>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> >>>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no p=
ath
> >>>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into =
free
> >>>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or befor=
e
> >>>>>    swap-out makes progress), the zone is declared all_unreclaimable=
 and
> >>>>>    the OOM killer fires despite large free_cma.
> >>>>
> >>>> So what happens when you have your real CMA user to request the rese=
rved
> >>>> CMA and it is occupied by movable allocation that simply cannot be m=
oved
> >>>> because there is no target to move it.
> >>>>
> >>>> In other words isn't this just moving the problem around?
> >>>
> >>> Not necessarily.
> >>>
> >>> Ther is a CMA user that does not need CMA till the end of kernel
> >>> life. They use it only just before kernel performs kexec. This is KHO=
.
> >>> and KHO reserve CMA at the beginning of the boot and this CMA memory
> >>> remains till the end of the kernel life.
> >>
> >> OK, this is similar to crashdump kernel cma reservation.
> >>
> >>> CMA area currently anyway are used for movable pages. It is just
> >>> allocated based on some conditional rules. What I am proposing is to
> >>> conditionally enable (which will also be configurable) [0] the migrat=
ion of
> >>> movable pages to CMA area. This will utilize the memory properly and
> >>> avoid unnecessary OOM caused by non-movable pages when certain CMA ar=
ea
> >>> never going to be used till the end of the kernel lifetime.
> >>
> >> So essentially you would like to consider (some) CMAs as a memory tier
> >> and allow demotion to them, right?
> >>
> >> Whether that is a viable plan I cannot tell. It seems that kho and kdu=
mp
> >> are mostly piggy backing on CMA just because it is an existing mechani=
ms
> >> to have a reusable memory with some constrains.
> >
> > Well, yeah :)
> >
> > In older kernels kdump just reserved a chunk of memory at boot and that=
 was
> > completely unusable in runtime.
> >
> > With CMA, the memory that kdump/kho will use during kexec has usage
> > constraints but it's still available during runtime.
>
> Time to consider guaranteed CMA[1] again?

Yah, I kinda fropped the ball on this one with all the other
AI-related craze going on. Happy to pick it up once I have some
breathing room again.

>
> [1] https://lwn.net/Articles/1016844/
>
> >
> >> Anyway I would look into
> >> how/whether memory tiering approach could be leveraged for this purpos=
e
> >> first rather than inventing a copletely new approach.
> >> --
> >> Michal Hocko
> >> SUSE Labs
> >
> > --
> > Sincerely yours,
> > Mike.
>
>
> Best Regards,
> Yan, Zi

