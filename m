Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F600606A323
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2XLqWfG;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=0DjHupLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=; b=E2XLqWfGQBCJr9
	HQDK7ZCSr14cv7YqSL8wCfMCFBju5y2jswEAkdfr5i1ZvqmxZ249pF7FGS2dDl2SL5jD0y9l4DBuD
	cbDQh6xxdA476vOCaAEEeVnHXQOQxPmlVLylZ5a1WWsIxLdJXWCBV0blcckzIe//EDuxDcaRZImGl
	vRA1pQtt2NYlNv0Xmt4eCr+zOwt3uiBMi8zC6qaBbor7frmx10E+V5rrbhFMlEP0wyqu6b9A0C8V+
	x3rhVy/fhhN3egIEwuvb/iQ0LhPKOta3VZXk8jaGMD4qKatlPNSFO4FBkdsbZmnQ4R/a0OabV/t75
	3R4BYkP8zpFB3K/0VWxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcl9-0000000ErxO-3xTY;
	Thu, 10 Dec 2026 11:56:27 +0000
Received: from mail-ua1-x929.google.com ([2607:f8b0:4864:20::929])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcl6-0000000ErwO-3Ld9
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 11:56:26 +0000
Received: by mail-ua1-x929.google.com with SMTP id a1e0cc1a2514c-99e1babd683so244743241.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 03:56:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903783; cv=none;
        d=google.com; s=arc-20260327;
        b=WKNwAecNtumV1KspdBUTHp2G0vaLrfZbN10nDyikbqZO1QIfG8dYnneBZOT4n7oRFt
         nQY2OyPLIM/dXvrN49USKzpOsJ2On8OJDUlFwnDH66bZCQzTY7PcJclLpHNRHeUfJ7vB
         eEiqcp4DAV1iBl9XiDazU+9X7gJa6glm0pbBX9inVA2eWHw1u5QIznZjdEvUVWjwEAL8
         c5XmFq+slY/OamJsr4L8S6Pu+iUKrojAbTCI2udNBVHhqnEW2cznsRjjluhktaSM+0UO
         3zKa9mHWPXyATUFYeKfu74c8Lb6hHkDv+er5b0KUBp0yTYOLdGSWnLSEpWpcfmsAXiyM
         oURQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        fh=Ljxoq/PcyY8q8cAFdm6Jld+g1YM9QsRXxkPBs1atLC8=;
        b=dx2qCAuaGMSYSyj63sWZrGHcWb5leg0ADJqGMy7+wMms1gDgCsuwi+edbEdLxtZ+2c
         IlyrjMWLcAmN3EeyhAjz1SZ648eEL7XfCDpQBU1OMXad/XLvvvzVXgEouJkgixrGCt8B
         AWsW/fjKODRjXEqzpKPByGhTCy8SMIdfIE2rM4iWN57dh6ehujlUsSj46xjPdLZyOT+B
         W2VIs9EQ+sMH9P1Gu8BYRJfIVSXbl7FYUxYUnSfJ4ONvgn/JAC5ACetWD8GeYhNefaLk
         QwF76ZNNFZnDRNTRFXGcTd5h9F2FXemmbPCJtDMdtKUkpbVB7b4q+gNewyDP6901y3BK
         TjnQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903783; x=1797508583; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=0DjHupLYEFg88iNMGG2MJyQr3g563RLTJ6zszvZ31bffCX2cJaWZ/4/0fs5ewGBzRx
         lVAPSUi3CTdjWiFWBExgfG1UdynWLkID4b30sKZh2+hCGSlr2Djd3wVoigvC/1LR+h4M
         25tNE5nDSjj1Mnak9ykkxdWtD+8asKLKUWHNJCZDUIWZGJs1FzyNeEpUCdV6ojoD7H8/
         pCC6NPhm3De2U1gSU3aTkSinTXuwta7gwhVDklRUucFlS865B1xB7sHEeLDw5JxD3zGw
         wyhvsPu8+3GCGUU0nIDXaDqghmpJcEY/nR2W891XwHpJWRitFjDo9vVqCjb74Dnf6HIb
         J0Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903783; x=1797508583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=sKkSsxgKI39p3tiQuO9STouYQ5sp5agOWoSHGoN/DHUU5GmHvpIyU64vx3KXiAsPPO
         ZLZDQLqKHcj8owgtZWlxpW+i0VbBzv+Qd72uih8MNkUXtE5hEkMsqAW7rz8C3SyJeBY4
         CypKICbMCCMoMSEo+gk0nPNQ8WRbVr53asurX3vN06w4QMvkfvAfOh+iqhTby6Pry8YQ
         M0WGk56tHm9uD7Per0RPj0g5iLXVWhhVah4lnyBH1bIaonfC0wZ6xppZ/oV3I+9TwLaJ
         Bs9iN+TYNVtslLZbmFUzDMXI1kueQijhJBobfktkgLpdGyyAjJTMAzHMxhOsWxlI1WvQ
         qkcQ==
X-Forwarded-Encrypted: i=1; AL+hErHxSrmBmj0atP78zFJ+l9/k0DziT9heW+F5AoNp0w1MPtusC/qGzL/9iwCSYccSY9PYnj2UWg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHR6SAd30SXHVKVpfXhSaCf19+0bhUjtyolwi3UKkeH3RJI62HS
	jzFA48gsTwmODev3dypOlG3j/D3+hc6RtKGMEAIUgMu7xhgc/x0f5H7NzynfAc8ZePIL/K/f4dC
	yXMPHgYmgADsj/Y2lOWF+r/aRFjb321dNPK9EyHPeCA==
X-Gm-Gg: AZFdTZf4oJecGAx94vp7mMvqcZZ2Df+ZgSJbpcdCzWsrVGxP3MFb0bggyzZXa7ahqFQ
	mN2IJLrmGdCKd67Bs33gm7NrrUYBdMOf70GNKRouXKj/YiE0mzZtbnYO5UanrSGZu7ehtc+mDYQ
	DIJEOg0hDeT050eGfX7+eoywGpzJ/svE04/S3zy6QtWbR/P2X8gzonsPQMCxflCA45cOi7aXfvh
	Pzg3JfIRvYbIj2wvlEcpiiHMHm1jBOSEfjSUOV3EaGD+8gID8UjjOoBLq3yuQS8r++vyj+OJaxJ
	K6CmWlylv13W4w3zy1FmueyTuKfY3dyQar356emP6DYWZEz+b/ttHG45aeWzMTjXM98qzXO08lN
	8llBPs5j+VR8ukLOfS3TKxEZs5lFqy3xTER117gZsIo2UOlg1vN74D0fj7zb6WxoLHBiSdPtaY2
	keDrGZv124uw==
X-Received: by 2002:a05:6102:a51:b0:7db:1584:498d with SMTP id
 ada2fe7eead31-7db48fc48f9mr3557176137.30.1796903783379; Thu, 10 Dec 2026
 03:56:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
In-Reply-To: <axqS0Bl-G4h1fyn9@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:56:11 +0200
X-Gm-Features: Aa3M54r3XCjDNGaDbg4lc1NNrn8x_OlMvjPzR5DFdqS8a3PWYCgBpC2iKvQNBz8
Message-ID: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035625_131094_43037596 
X-CRM114-Status: GOOD (  15.30  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org>=
 wrote:
> > >
> > > Hi Avi,
> > >
> > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > KHO requires a bunch of memory to be migrateable. This conflicts wi=
th
> > > > applications that preallocate and mlock the majority of system memo=
ry;
> > > > they may start, but any reserve they leave for the kernel will be
> > > > shared with this reserved movable memory, and OOM will not be far a=
way.
> > > >
> > > > Since distributions are moving to default KHO to enabled, add a way
> > > > to back off without resorting to a lengthy system restart.
> > >
> > > They really shouldn't.
> > > Which distros do that?
> >
> > Ubuntu 26.04.
>
> It feels more like a launchpad bug to file.
>

Here I can get my patches rejected as too ugly. That's a much better
experience than launchpad where I just get ignored.

