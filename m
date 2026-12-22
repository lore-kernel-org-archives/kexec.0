Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3A8606A333
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 13:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ec5mgCwu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoxLdd2n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nvmSBNDGOv6dzXaZX/SkqAnY9Ty+yzmc1MOmPB0iw7U=; b=Ec5mgCwu/qXitC
	Mg2wTltdKLkNMORRNb/j7rJ4D9cJivtpRv1/BOx0aijQhGUzf6Xx8RRuAeshxOgH1EjP005OtwA1c
	G0iJqXdPcufHLnSsThWYN9Skt7PHfl/0bXHLV3UIW1NLCdIJOZ5sBA2AjI/f5QFt45tSEv8qF4PZY
	lJ5Z/S9zmpPpnPj4hQo5j6oGUg/i+U3HWwnLNu9gGFT7u14Aci3+ac01NtUHhlL0SsNTsVD68iWku
	Z/usz/aV7qCDHLbKVFp8Bouak/5j3sjgwch9jZyvPBn0IA2tyhkwb3jGYyJdvgd0RJ4DIVNk9J3KP
	+JOWFDEjK45K6vw9n0yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzjP-0000000AjUz-1Uhl;
	Tue, 22 Dec 2026 13:16:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzjO-0000000AjUo-1YFc;
	Tue, 22 Dec 2026 13:16:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D361A4039A;
	Tue, 22 Dec 2026 13:16:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15F71F000D9;
	Tue, 22 Dec 2026 13:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945401;
	bh=nvmSBNDGOv6dzXaZX/SkqAnY9Ty+yzmc1MOmPB0iw7U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KoxLdd2nGVEZXln6XHm+O9ZOqtsukhM4YToUVkMa6dM5F9oD0mKdeIUsgmP5IBy96
	 z3fhrFG42xWaI1i8Wxsh7ULliO5RWGqliFhGwimuzLEbdGYayfWOsHkDQ4M3wZItV9
	 XKiRn1zbBsy6/Z8DfoWZtzKRRjR2tIUF1xYhr//Jb2VoKxc+B9TbkpIDmIijpDRnkq
	 Ayw16Drse8nDB2rk7+pbmvKEBajHOVfCCX4KAwP9GllF9+a5e74JSPRt3YDj4oXf2q
	 OAIb/mh4nuuJ+l3Jcrovnz7U0zhuZofdT+kDLry/O/dXRcac1/fbFFC6y1zeMaSl+e
	 kxuPAG2vuIMPg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree
 property name
From: Pasha Tatashin <tatashin@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
 linux-mm@kvack.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261222071055.597-1-kazuruuni@gmail.com>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
 <ayesLWYsZz_OB3H1@kernel.org> <20261222071055.597-1-kazuruuni@gmail.com>
Date: Tue, 22 Dec 2026 08:16:39 -0500
Message-Id: <179794539956.2593083.11726110912018451516.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1031; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=t2jqlMaw+YRWjFOJDjcrs37hZbcLTHeoMwSNnXOokb8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKng3WggxJrkXroIQZX1nf131QLFEeLudkbP9m
 Qmr64Lk+reJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayp4NwAKCRC7dyhM23N6
 3rKpD/wJare7Cru2jr0L5siJmvX6iZJPOpJjtLNPj/GyVRpgheYSDYpAqoLNfythjEVaaN58shQ
 6ycLO6nwKHnIgl0PIGvzgX1DCw/E78RYlJtN3Q2BT/wMvL4S9DtS2JSCS+j8KulGtPcMBq5P2DT
 Fk8fD+2vXPjNXATPsnEEhQmq+6wvkH66BgdY7WhbRgYinP9YvXuuG7l8MmYQ4CKZ1JqvQ8+SKJt
 qLAxgh32otygun87ZUYoRrbpOlnt7xouMIwljOPP6LcdOKNZXnVTMMFE7eFfd4oD+s6g1ohTq5G
 4IAXY0GBZABCXXOxZvZLujXVZ135XIQneUeoi6sC6rrMQC4rVSvnVMc0jIf+WEG9qY6suc0qtmb
 Fe5lI66VkSq5S6zF1ivVF/hFiy2OvHnLA05Wq0uT4zubVbjcaxVXKmz0ShDCkAtSlXNztCzIVq9
 7ORX0vLzxvM+Z68jMw+ar4EFPFYjD/9pBNfrp8F5WF2y6szjEZ97qhdo6ALI+TGY+PzEloZYAkz
 LL3gl4UTbE5IA53vjZi11XVMJSHkcuSt1su2rLxi4K7ksMw/P3Yf86xtyd3Bg3kRugLGQcFJ08V
 JnxS3KtmHhs/nWS3y/YopLEyU0yZ7OGFDIk5gBysO1Hf4wadL6FbdnAsuDCKR5mVIUDJhslhsGE
 c9pcDBIqrHg2Jug==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 09:10:54+02:00, Seke Kazuru wrote:
> Hi Mike,
> 
> On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> 
> > Please don't top-post on the Linux kernel mailing lists.
> 
> Sorry about that.
> 
> > https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/
> 
> Thanks.
> 
> > The renaming series should have bumped compatibility string, that's the
> > only fix required.
> 
> Agreed that the string should change. One thing on arm64: the
> compatible check is in kho_populate(), and early_init_dt_check_kho()
> returns before calling it when linux,kho-bootmem is missing. So with
> "kho-v5", an update from v7.3 on arm64 would still drop the handover
> with no message. On x86 the receiver would print "incompatible with
> 'kho-v5'".
> 
> Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
> and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
> present without linux,kho-bootmem?

It sounds good, thanks!

-- 
Pasha


