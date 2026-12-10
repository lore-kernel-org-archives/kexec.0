Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9459606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 16:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y4vrgtx8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3aGrlTy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VnSbDTZCXNLGhqbdjihtAjjXBqIR6OTRXsZmU7voKWg=; b=y4vrgtx8TjOkbU
	SgB0/ubcnIFLv8KcMMnh1jQbdjClPIvsWEWMRFTZx1Fy/BnSo46nDXh9Hl+E8BZfRbQXADDoIAqiY
	zUcZ5OdlT+Ch9fOkhtcEFnUCcJNp/D2zOnM0ofaMN5FKD9/BUE2UWrINojQka6H9EcVhI0jPx6nrk
	m0y4b5Ce9MhlPWbssKmlfiMbwwNOwP/t9DAze0o0AvdCj+Yinv5wmkJAW637vi1/bqJRoTv9WT3dT
	K7DJqN98/BGFInBstbpGPqVaBsWq5Gc78f4F76X+bM1XVlN5WfHSk2dMfOhELjLSnYqypzlCTzlNI
	su7mK0UVpgf3TqMnpGHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhAJ-0000000G09H-24Nc;
	Thu, 10 Dec 2026 16:38:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhAI-0000000G097-17QQ
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 16:38:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D88F841A5C;
	Thu, 10 Dec 2026 16:38:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4A21F0092B;
	Thu, 10 Dec 2026 16:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920721;
	bh=VnSbDTZCXNLGhqbdjihtAjjXBqIR6OTRXsZmU7voKWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P3aGrlTyGt121K8gqzFXJG1Lc1+HPTni7blc0y268hYnFQlhdv6vF9/PytFUR/jn4
	 AUaTGK6cyPtyO1yIc0dFUQKPet0LqrU09g/JQV7TX867A3Rnj3YDkSQ4g7rukyxWkN
	 feefDOr6E5qhLiRNM2JaYvJDVtIOZdXVs+QpLg8vYOvDob/85Al0+G7xlFZIjEJzpf
	 ULyZ+dMud5rnpVfEWq41nyqrAhTggc1O7EMsjlukcZ8p+qUlzC9xuGkEri+UO4CsIu
	 dLXQ4RFY9KFW6J18RM6wCs1iaYtpT+HJ4VjfxoQZTBXryz0p2pTSl8UYqJMSMKpPLt
	 ILKCUOBd2JrsA==
Message-ID: <sashiko-outbox-261618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] riscv: kexec_file: validate section index before
 reading section name
To: "lite luna" <NicoleBarnes6102@outlook.com>, =?utf-8?b?cGp3QGtlcm5l?=
 =?utf-8?b?bC5vcmc=?= <pjw@kernel.org>, =?utf-8?b?cGFsbWVyQGRhYmJlbHQu?=
 =?utf-8?b?Y29t?= <palmer@dabbelt.com>, =?utf-8?b?YW91QGVlY3MuYmVya2Vs?=
 =?utf-8?b?ZXkuZWR1?= <aou@eecs.berkeley.edu>, =?utf-8?b?YWxleEBnaGl0aS5m?=
 =?utf-8?b?cg==?= <alex@ghiti.fr>
Cc: =?utf-8?b?YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZw==?= <akpm@linux-foundation.org>,
 =?utf-8?b?YmFvcXVhbi5oZUBsaW51eC5kZXY=?= <baoquan.he@linux.dev>,
 =?utf-8?b?cnBwdEBrZXJuZWwub3Jn?= <rppt@kernel.org>, =?utf-8?b?cGFzaGEu?=
 =?utf-8?b?dGF0YXNoaW5Ac29sZWVuLmNvbQ==?= <pasha.tatashin@soleen.com>,
 =?utf-8?b?cHJhdHl1c2hAa2VybmVsLm9yZw==?= <pratyush@kernel.org>,
 =?utf-8?b?a2V4ZWNAbGlzdHMuaW5mcmFkZWFkLm9yZw==?= <kexec@lists.infradead.org>
In-Reply-To: <DM5PR20MB2134A2A82E6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134A2A82E6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:38:40 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] riscv: kexec_file: missing Fixes trailer for out-of-bounds read
  fix
- [Low] riscv: kexec_file: Author header and Signed-off-by trailer
  mismatch
--

commit 227fc8776d5fed5443ab4817c554d4dd5cea0028
Author: lite luna <NicoleBarnes6102@outlook.com>

> riscv: kexec_file: validate section index before reading section name
>
> When sym->st_name is 0, arch_kexec_apply_relocations_add() reads
> sechdrs[sym->st_shndx].sh_name before checking st_shndx.  For SHN_ABS
> or an index >=3D e_shnum this reads past the section header table.  The
> in-tree purgatory has no such symbol, so only a malformed purgatory
> triggers it.
>
> Move symbol name lookup into the out-of-range error branch after
> handling SHN_ABS and checking sym->st_shndx >=3D pi->ehdr->e_shnum.
> Use strtab + sym->st_name when non-zero and "<unnamed>" otherwise, and
> remove the unused shstrtab lookup.
>
> Verified under QEMU virt with KASAN and a temporary KUnit test covering
> unnamed SHN_ABS relocations and out-of-range section indices.
>
> Assisted by Antigravity and Gemini for root-cause analysis, patch
> drafting, and QEMU KASAN testing.
>
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

[Severity: Low]
This fixes an out-of-bounds read introduced in commit 838b3e28488f
("RISC-V: Load purgatory in kexec_file").  Should this include:

  Fixes: 838b3e28488f ("RISC-V: Load purgatory in kexec_file")

[Severity: Low]
The Author header (lite luna <NicoleBarnes6102@outlook.com>) does not match
the Signed-off-by trailer (luna lite <nicolebarnes6102@outlook.com>) in
name order or email capitalization, which triggers a checkpatch warning.
Should both use the same name and email address?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DM5PR20MB2134A2A82E=
6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com?part=3D1

