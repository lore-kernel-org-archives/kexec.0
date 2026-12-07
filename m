Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3638E606A336
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 16:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iSUnNqZO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlonOkZR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/qjzYEbungP1Z31zg6H+Idj9NUDp2ELV2vIUhmxKWXU=; b=iSUnNqZOMywrYw
	L72HmyuUC0KwJcPoO6GPf/kPDkcha9SIfLYBgKRBa7T69zZWPB+mIYy7mptswSFEdPPcSYITMp/0E
	2YOu7vcSbaevC3v0sibdxvNo5cVgLNAjeNrjcThZxYk42IIwEdmTJr7DKk+Mjp17HIeCCHF2FKFPl
	7CXr3jNOUUK1Xe0ymO3Cfo4pKcDZekD1OTww1Qc66mQRjvcF5aZ3zEbgH1f3v+HwljMyqwa/CalF8
	GfIRV6he36CthXsvWmh/ZxjnlSUw6W3PpRTBPaJl+jibCXQX6WIJILPbmAUTsTOKkc1zAUh8PpkCz
	N/2/BPisTowsTbPIvh1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabC6-00000006LQp-32aE;
	Mon, 07 Dec 2026 16:04:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabC5-00000006LQj-2oZg
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 16:04:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B862860DF2;
	Mon,  7 Dec 2026 16:04:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB681F00A1B;
	Mon,  7 Dec 2026 16:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659440;
	bh=/qjzYEbungP1Z31zg6H+Idj9NUDp2ELV2vIUhmxKWXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UlonOkZRsojftfDLor7DIyOzcP+Fr0nXMB/CEQ5o7WJkg9p7rx9AGcHJx2i27nD4R
	 34lvuYNXcR6gSdtfKBvMbblmmL/cTdKfVDVG26ZSk/91Ucvwi1vmbb0h626vRHELOm
	 t1YW/OyvxZ/loc1taI2vSyLvEI3fT76UwlNjhN4cgx4ViuOyjxUXZ52vA4pWjZXBF2
	 jUM03TRCiUNlUwCpwUfsFYxkSTHH8dG+o/8gyz6Kc29JIVg6A2ddrrIQfJlsn9sM2C
	 bjT5sKLsKeVED+L3oaVTq/SV5uCq873FM6qgUXKBINDSWfLSkUe+bMhhwAtORaHmQx
	 /uN1voFujCo7A==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Shuah Khan <shuah@kernel.org>,
	kexec@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
Date: Mon,  7 Dec 2026 18:03:54 +0200
Message-ID: <179665942744.3557154.17983157234918584170.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org>
References: <20261204123303.3067471-1-sashal@kernel.org>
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

On Fri, 04 Dec 2026 07:33:03 -0500, Sasha Levin wrote:
> The unknown_ioctl_number test passes TCGETS to a session fd. On powerpc
> TCGETS is _IOR('t', 19, struct termios), and nothing that liveupdate.c
> includes declares struct termios, so the test does not build there:
> 
>   liveupdate.c:560:37: error: invalid application of 'sizeof' to
>     incomplete type 'struct termios'
> 
> [...]

Applied to all branch of liveupdate/linux.git tree, thanks!

[1/1] selftests/liveupdate: include <termios.h> for TCGETS
      commit: a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: all

--
Sincerely yours,
Mike.


