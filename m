Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D846606A32C
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 10:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p7pWpOo5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJZ2kljD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tUnuFLlDzoIagzM8PbkY/t4Ocq+b453J43QpoSSDsYo=; b=p7pWpOo5ABKimY
	ins62YhKWTl93hmbJGbdBz5l3m/W362ycpqSSuetSWnK0DxVycriAdbtSVIqw8GfpB+QPp+AHhHjQ
	AnYtYc19rJMKGPjoEYblKGb89XgGKw/NPspYH0QlnDlRSKLonQFpBXJS70RAlQG62BJbp1ifEbuSc
	rriwH8Pf/QRtn9VnOzvbe7545I3KfLxTr91SH57p/x3DB39OXWY/RwEV98QZlPDy0S7khuH2bl2j5
	kyQBy0t469oATC0W0a/EEjwy6Y1OPpU/ZygeI4p4EuQrdQ8iCI6ArKgc9sFyosuAGJBiUG+otkkmr
	Q2jbzH7VX7hmNMhE1v7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgz0-00000004bhH-0Bwo;
	Sun, 13 Dec 2026 10:39:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgyy-00000004bfn-1Kz9
	for kexec@lists.infradead.org;
	Sun, 13 Dec 2026 10:39:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 191474352A;
	Sun, 13 Dec 2026 10:39:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180991F01562;
	Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158348;
	bh=tUnuFLlDzoIagzM8PbkY/t4Ocq+b453J43QpoSSDsYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gJZ2kljDplZwH4CjVAxijQ29cc1g/G7OAvmFYtahWBMtMZs71n0JGDeXzLwT6VZpz
	 oTO+i8oeZtcQiMpcjAxmnthkcNcwnPIqVbWuBpO/LQ9K7dRx+Qsh8LJRO4CbZqZKJi
	 aZCfwYRA9I1WIfHgG7LzRErzx6VihLV4c1NFMp2Pw41oo8bOeuVYByQFOQS6JH7NZT
	 YLeOTVC7Gov2Q1h0isdy4KlOm3I8csJUYyTqFt7HvVpb7SyCw2/avBxlcfqegeHXYT
	 8PDXSBcdp4I/ENhO6VOJBdrMDwxumbtf5jCCaaLanmiqL40QiIRIoZKj3vJnMnaadl
	 S2zalQl+DVR2g==
From: Mike Rapoport <rppt@kernel.org>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	liveupdate@lists.linux.dev,
	Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
Date: Sun, 13 Dec 2026 12:38:54 +0200
Message-ID: <179715832015.737179.8439643830619113342.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 10 Dec 2026 23:23:51 -0500, Pasha Tatashin wrote:
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
> 
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: update mailing list for live update
      commit: 8ad30ce520950c6fe544a38df7762a007ec5b5dc

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


