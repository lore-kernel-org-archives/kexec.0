Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79579606A683
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 18:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vO/8Rvs4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuO0E6nz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tZVEWSjyD1JMiJcl4ZOXmuo/dTdK2K5Ot7mFj9C8TRU=; b=vO/8Rvs45Jo9uU
	6Jp3bcn0wmZp3X+k+Ev0YBIHV9CcNKfeAYf/WeCl2Zqe+9kJ1/XvdTdcXLfY6ThWiSVfi6E6bmjcY
	+jgGWHzmv4Jg6nRDs7yF4RfzfALqTdTM78ix8GYwQgn7dO7ayeSf/i3L3OIMrFchIQLM2zlFy7U7Z
	F2fJTHxdaDZXejv5T7eQpQEX+trjZG68v2a2dcN46HvnIxrQkQiduef3eQh9B7kdqb8pRaUNDYHSW
	c61WEKLptHIpZmG8u6+copgu5zemL1zs0FcB1OPSDuhPATtIHL/rh/AhN1ALfraTMTEMwI1gKq81t
	LekmGVKwlr0NLIZU3PHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLHk-00000000QYd-44Oc;
	Thu, 31 Dec 2026 18:54:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLHh-00000000QXt-3Ty1
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 18:53:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57D754453C;
	Thu, 31 Dec 2026 18:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFB2B1F000CA;
	Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743237;
	bh=tZVEWSjyD1JMiJcl4ZOXmuo/dTdK2K5Ot7mFj9C8TRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TuO0E6nzZ5PcKANdrmg/c0zDefyPtp/OHeY1B0BCN1TK+KGL8TDFBEz1neA6gt3+J
	 1GzJMnPMubb+5MDcl4SVGdenIATPqIV2iUBgflSJL04sc/1xufHmxXtmYXD8VfWCM6
	 7AF/qgjf0gynUEbPDa7A6gTj9UibJBThf5hgZbW+3MO+mb60ws76GZB9T6Ofd0PNVo
	 ppc6BUEje5gHuzWbFKUTcur4vETHpmlYCQCNyyGqTC5lb99SnDH+51yXP287sZ0g0n
	 U10gxI6u2OcfJKX5Vuv/Wz8KkQHX7S3nu9wMIXdzV+jIeVyYjrZQd4/JuDNOlkv4q9
	 ku13H1NOOEYXg==
Message-ID: <sashiko-outbox-294161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:56 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: kexec: missing Fixes trailer for commit 274cdcb1c004 in
  kho_add_chosen()
--

commit 0fdd47877b669da6baf8a87443b007132fbd77d5
Author: Pasha Tatashin <tatashin@kernel.org>

> of: kexec: remove stale kho properties even without kho support
>
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
>
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This looks like a bug fix for kho_add_chosen(), which was introduced with
the #ifdef CONFIG_KEXEC_HANDOVER guard around the fdt_delprop() calls.
Should this include:

  Fixes: 274cdcb1c004 ("arm64: add KHO support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D3

