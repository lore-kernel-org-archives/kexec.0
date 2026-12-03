Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C845606B3AC
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R0uYRpgn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnuCCd2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uJLpXP4g1HD8y96ll/4bEd3sFWSs7W8Saegx2qCqtQg=; b=R0uYRpgn5w5SnG
	x+OokMAkWBjysvb+5JZNYkp6O8AWqC8k7+esBtN+oB/F3r53CNbF8Fb9h6RmhkgcV0OVzM7xDaBea
	Gx/H5Q5XvDp8YKrBDgivqvcjwnsc6kVe0f7tJllX/LjbeagZvyu3auaFXwP0QjbIlZRmY0UNVmTUG
	waXMWdVCJUO6yhMdEeIWyEDNcF3sp6A8z22KFn9jRb4xTkTl5CrzjcYn5KuI+xokYiu7XUFaotsBR
	DY/wu8Xn+aND1n5fvZHwjZgV3Nm+pcIZsMx686wwkj5qLZ9jXLV3cw+nR25L9ybplQMq7bQuokuUq
	iLB4dZLJ4rObRsMJRDQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Hz-0000000F2ps-0yWe;
	Thu, 03 Dec 2026 15:00:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Hx-0000000F2oc-2mTc
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 15:00:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D149416FE;
	Thu,  3 Dec 2026 15:00:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A4A1F00933;
	Thu,  3 Dec 2026 14:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309999;
	bh=uJLpXP4g1HD8y96ll/4bEd3sFWSs7W8Saegx2qCqtQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnuCCd2KIADReLK8e6L50H1Ni9og/3xlK+TVVTqHQUNvfRXaBae9OMbO+yF87Nc3c
	 CHmYFB27PqsK4kMnBbriOXO0QWL7QYwKshziBb7n/kBEpOldpngBhKntTWerHI+vqS
	 gerf6rbJcBx1EAmdVOQn4rFzUM69s2wSwmPSD0odewJ+zVnIIhqlowY/7tQKNSBlW1
	 Nr5v0GUOZyRkjrLBoVOFO9HRezGfwrQjTR2RvpJ4dVdrTTB2Ieas5oVkUx8qOOhZvH
	 Y7FvD/qBlv/1eDqYeT1sZjs7T56kmIr48n1+Vsi6a/iBpBEtMhwuszSDGzhtCF5G81
	 +asWAAJEPVmiw==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kselftest@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	sashiko-bot@kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
Date: Thu,  3 Dec 2026 16:59:52 +0200
Message-ID: <179630987979.2072116.14430151660886493574.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Wed, 02 Dec 2026 14:44:38 -0800, Chris Down wrote:
> luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
> outside their ops table, but ENOTTY for an in-table number whose full
> command does not match. That contradicts the errno contract in
> include/uapi/linux/liveupdate.h, and it means a program cannot tell an
> ioctl the kernel does not have from a known ioctl with a bad argument.
> It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
      commit: b36e33d8903d7ebcf5a5ab87c4a057eb6eec19df
[2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl numbers
      commit: 6f8be8fa8e6f98d30949762d4e73cedad280dbdb

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


