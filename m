Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9A3606A330
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gFcLbJBw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhuQpcR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WKg3d4ouNXoSG6CnmOo4XTdbXQ0xhnmnNsfK0/a8MWU=; b=gFcLbJBwrjg2oiRdu66JYQ+/O7
	CAwgKuq/vzsvb9cSmtIzF21hcW/avm8a2bxRRwtPbzCHd4Y+3YxzUbA8oy5aAXtuGLrLZiu/+ag0D
	d1x/939d284x03Aq9L1ANhqHBjDgVXvTcpeMoyzQ5Sc0c5RYjwbRzFzQY5TiSqKx+wV2d+AttLLxa
	H+2SW8mpOCbir+yCs94ZIFJJReKCfYuhuI9whoB3A3Vdkk2FmPDGyKjntR2J0VCyX6leV2qUhvad4
	2ftcF/kyxdOtt+oYXexIzIR1YcIRkUs12yKvF0Bo/4bG8eZxyT5M6805GjdZc7bzbDeGpya1vgPm7
	r27ghoJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd6f-0000000ExQk-2lkx;
	Thu, 10 Dec 2026 12:18:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd6d-0000000ExQI-3cxn
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:18:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96B5D410CF;
	Thu, 10 Dec 2026 12:18:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7981F0092B;
	Thu, 10 Dec 2026 12:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905119;
	bh=WKg3d4ouNXoSG6CnmOo4XTdbXQ0xhnmnNsfK0/a8MWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JhuQpcR/gmrAO74Pumo/Qg7la3P/qYTo8FuUfTGr6iTkDIBDtyE7MHGLB6W8NuaaQ
	 e65bVpHzVE4S8EgMtmvpVexpA81vSzaSH7acVwU/u+UOWU4tyME3nSHX0zjp1IEZZi
	 XiWgpzVPVJ7Bz+84c7p/OX5w/b1mGUFuP4NsytnrY8w7PIKumUwQQAT/k5uBwCLZEB
	 hfZfPClIJvkFo+yHZnDWsPWBYfbUJdscgJv9kPLLO4wh7Wjv1iWReRD04azpAShYlE
	 MJrlrnmiQDvWgUdbu7XvZKyZBLo69GellREaRKC4Q9Vr9geqDiov1vrY0Qgdkpg2fT
	 KOHHavU6XX5DA==
Date: Thu, 10 Dec 2026 14:18:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqYlGgYaYvfDaqc@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org>
 <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
 <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:56:11PM +0200, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:54 PM Mike Rapoport <rppt@kernel.org> wrote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44 PM Mike Rapoport <rppt@kernel.org> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts with
> > > > > applications that preallocate and mlock the majority of system memory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a way
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> 
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

I remember they actually resolved a few issues I opened there. Took them a
while though.

Like David said, we don't want to add kludges in core-mm solely for KHO, so
the best I can offer is kho=off on the command line :)

And the docs update:

https://lore.kernel.org/all/20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org

I'm going to merge Really Soon.

-- 
Sincerely yours,
Mike.

