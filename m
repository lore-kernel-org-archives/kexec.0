Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80E1606A31F
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 18:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fs/ernfo;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oIu4Q4N0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=; b=Fs/ernfokEPMTO
	iT2suhhT+F6J/LAJYIIwIpOCllNKEqZhBHJd8kL5Y74rMy01LMYsnUVNLC/eOVma/0XAZj4BkdXYW
	U5OfWV3dhCFk1HEquKtB1Ys2nGZGKvCREGUW3WDLmz/8MOXZx5qJ666Iyp4EFY39wGDVdzLKTHR8s
	WnSBSwCPTOXk/VbjhjspYFwzv1PBiWCfJVrU0JDyJlu08yof5G4AA5Xps1FStlz/I10Dh8hcgrS6v
	CUTTx8iwMCEejJOqCr/eG0K3Yc2LC/tlAVz7AvQiopRk3oBpq2NFeU6Eyicu/+GedddEaLvPKhnaD
	kk1ivBPCY5saSZ850N7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAnL-00000008Wvu-1GCb;
	Mon, 14 Dec 2026 18:29:07 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAnF-00000008WtQ-0khl
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 18:29:03 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55b2b09e44so557719866b.0
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 10:28:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272938; cv=none;
        d=google.com; s=arc-20260327;
        b=ef1rX0zVpRQttQz+uf3hhz+4kH13X6xzmQhxYV+MyqdodJlE52oMxna/p9DHG7hfQH
         hVwA4BococS7t0rgGgz4E/5Ou5E+JebEqpfMPmmBAaUqmluTAJgZwClHNB2e3yuAimKV
         UiMF58LZA6eyzLuAVWWYXap96dvfSijOxw15cY3ZMsrDvoLJx/f+ZtpFkrh/sGkZbhzm
         Q08BQj8gfatTQ1yAk2Z4GFiJoM1GUoKnICVEsjDqjR++icQVlN/MJGOw4lSXkUzSBJWp
         FawxvIM66puGXgPP69cUsshUDs2iGCBQgAy8dPync4zJCg/y4BUqTVXiU7ipj71AYWvD
         zlqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        fh=wemPd4VIfs/Ej+4rC/QReo/bImveE9h3zZFVCVhRDBA=;
        b=WA4FjxpEP1e3qSMbKZ5bchsLHm6ocQOAUScGI1uplUjk6aqF0yq51XZcAjoQAI5jGx
         YltBo3FRGc/fpAT0cTglvURyQAqj3KZ9O7hpr/bbOmwCWw/p2GxtXGijBDY5yWoEqniI
         5MBCDgQmDTRRABovYC85hrc1+q+j65b2bNslJsY86qDH8uooHWrpZQcJmnqeglgHqk0U
         6Y8Sz/H8PFVRjGmJZoQ0vwGXTRHeND1iZSnq+roqO4rEW4oFC/VAifMEs2FNthGFB0lA
         bcMIm0n+kXwr0KE00ebVdWyTSDL2mJa3IYrNsZCvlZmXq7JGj71m4uFP5/EFGRglqZo5
         lSow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272938; x=1797877738; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=oIu4Q4N03E/K2Aj7hZmwJfYUJyX9IrZbCGxBHxF5rgOXfPXTaHql+Y6pp2rgLndwdv
         Bb+oYJ5Nfigj/eslRWJ639B0BssWFHTlLZj2vCeQM52fTMO9qMLMXYr7DnY77E+C6da0
         7TTWR9arT4i/+dmH2F4ohVpXdec4fX/dqmQtMY5sBW+uPeU2FaQNlFamD6i0f12zzzGB
         9OJ4W8rd5L7qDttcTebkOOI0S1eOLFD4r1boE4VedYseSfqk9H+0L0ueAqGSgOML7zjh
         Zs27YUZmsVMXr7Cpf1d4X7bDl4bnkMfVfNwwC2n5g+rm6he6q2Djt/Kjp8dkZzzTVAFJ
         x8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272938; x=1797877738;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=D87fzYQ7zlP+YdqKJJZWdUskOqVsXsexuL7VJOEauP2wI7AuEcWxsXjuIe5qizAx3S
         IW0zimS0lckPL28vO/B8DmpARDngPTbHX1RizhGGxCJnI4eF9E4jleAsBUwAQqlL+fiL
         2frcdmIwutq5Bn0pWJsmxzuYBtlMSxYvUjWWN9+XuTHddQF02OlKtcf3qIJYQrDPpCD3
         pYxzAxu/FBlirJ4oE1QUmgjyFR6REXuLtjB9sv1uhBaUG5awL9ipExCi7mOy6UQvGFou
         XMlRu6tNKpkL2pfF8wsXBbSTnbDllWpIb1/rLYhCxbVjZuNCs3RWjoE2wTkRtRaaYtpt
         GMKQ==
X-Forwarded-Encrypted: i=1; AL+hErFV9dbRr/p+7+fVsUTWPAaoon2KxI0zcpZd4tSAbtyirBipEisvUzNTET7BMGK3SKLfAh8SdA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHF5AOmHSRLOEZtserJO10Z+Yvq1tcOMh+J9KkBBv/IZp83INrn
	1rLZb0LKE3OeP04h3GFwL7GEK2GPot/y58ObwuFi0/Qwvi0VlrV8eh+q9+Ba77EC3KPQcMPXmHM
	crCy6SoDS7q8s7UgrD9INzo/Sl7yDcWV9HnrIANzR
X-Gm-Gg: AZFdTZdqp0uFvd4eyxG6okc+gM48te4cZBKCJHU5pMDk9Xmmh9kxYXrWilis/eE+e17
	y4JuKlI3ZV9Y7gVB5Xytwpj8iS7DzHiahYaVNRVN/w2RDa6k7jDszwCAwDempA50gRfSF7dY3LR
	TA+LLybn0bH9ZlDSMoyoyFlrm5TCc2OKqDuVSIU30p4owwoZGiRHBb3VdtGQF5/plQXf1QwXsEb
	XhA1g7ggZVSNFTcvV0EGGasR7Ujtc6ZcNdH4b3OCKCG7+UCm6izu532O/KdqrcyYv45eY8siZRH
	N3SD+rzXTk7SUR0QBlEslVw8iTw3aR/WkdBj4Du6T/LNlxRslSN6555pc33QdbOlWD+kb+JI6YR
	rbnbEDU8t7Z39aD7zTJ9zlardRMNr/DBv1Xc87Qg2OSAlsEb5YEan/0Y6TeetnnyzwxmBywACr+
	LPpzaI
X-Received: by 2002:a17:907:3f88:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c55f3a7bc76mr475532666b.10.1797272937197; Mon, 14 Dec 2026
 10:28:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com> <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org> <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
In-Reply-To: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Mon, 14 Dec 2026 10:28:30 -0800
X-Gm-Features: Aa3M54q45W1dsi0-iASfzYqN6WFKiK1NoYHmL3F3E5fXVJKUMoIozjxARgrSlcs
Message-ID: <CALzav=cYKs3_zBTMnWJrsFLhP_uXJGhYbTL7wuj_Ls=mTZtudA@mail.gmail.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>, kexec <kexec-bounces@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_102901_423043_1F8B393A 
X-CRM114-Status: GOOD (  19.23  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 7:33=E2=80=AFAM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> On Fri Dec 11, 2026 at 11:09 AM EST, Christoph Hellwig wrote:
> > On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
> >> >> it, since that's how drivers like vfio-pci are expected to preserve
> >> >
> >> > The main concert is adding it without a real user, which is a comple=
te
> >> > no-go.  But even with a user like vfio-pci (which should have been p=
art
> >> > of the series) this looks dangerous enough to not be exported global=
ly.
> >>
> >> Why do you say it is dangerous? What's so bad with modules being able =
to
> >> register with live update?
> >
> > That you can now persist arbitrary state for every piece of loadable
> > code.  This includes every bit of malware.
>
> As David said, dropping this export from this selftest series and
> landing it together with users vfio-pci or iommufd makes sense to me.

Based on your reply on patch 7 and our discussion at the Live Update
bi-weekly meeting, I will keep this patch in v2.

In v2 I have added a note to the patch under the --- that explains
this patch is also needed by iommufd and vfio-pci with links to their
series so that reviewers have the full context.

