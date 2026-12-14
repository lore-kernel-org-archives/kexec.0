Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89341606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dOdVGd+T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCiWrDe3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jgF+DEUW3DMXreSZa4ucasjiaSP/vEJp+TTUkGrbk+Y=; b=dOdVGd+TfSdqPb
	wAnmHfzylN8WHjdb4pIgMDaiLQgX+gKmTSuvhwt5h5vqqFpD/Fs7GbSU/UzfqxKSm45kCebgn8X/b
	xruW4EQ6qnDIrav44CX3gzkDSVFaHso8dkSqkNGoMsOTMtnq/cqd6B5NNF8j2vVyoDnAzEaD8K6VT
	hzRaDRlpolrFtmo2kek0Hp9RCvp9xpuXX+s+z0Pbv5fFIZJaf2uLB9oHdAK/KUhODfkhA9V1DtBSn
	5suuve6AGMc98m3ZpKGIwwhUUh+8tubyItWqitlcA1IEhshlhCHl434j18Nt2a75oyXPRpM3l9I0b
	lVoGEP8MhTR7I/LTNMSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxQt-00000006Ada-45D8;
	Mon, 14 Dec 2026 04:13:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxQs-00000006AdU-22mt
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:13:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A609161273;
	Mon, 14 Dec 2026 04:13:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB43E1F00936;
	Mon, 14 Dec 2026 04:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221581;
	bh=jgF+DEUW3DMXreSZa4ucasjiaSP/vEJp+TTUkGrbk+Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GCiWrDe32jNBx4uOBssbcNxRT8j8ykRwZhhoy4Pi4MfpQGyLJQOaxQN+J7IhPLp5L
	 SET0qN/XDgN+gZU/T3wBuFDbHmDTbTqbrwtEOYf9JMhXNDGLOo1NGcj6YeU0Y2eiZh
	 NgL1YOqgy8wQM4OOzPhEKDHz7OdVy/SoTrHSFSPz3koihObq0jE+gbrquhYN8LgCGj
	 p9KDnTWERIKrYxXYuKx0xkuwIp9pqqCGyYBN7m6UXXDQ4AdxkdGrog9y/1Q4WEUwNW
	 XzvHWe3aDmh1JX0OMlHpkiduz2MTfVptxneqyB1kDr+9qZ757m9iyqJT4ZielNQXHf
	 VF09FBFT3H+hQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: pasha.tatashin@soleen.com, rppt@kernel.org, pratyush@kernel.org, 
 =?utf-8?q?Nevzat_Kutay_Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
Cc: shuah@kernel.org, kexec@lists.infradead.org, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
References: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
Subject: Re: [PATCH] selftests/liveupdate: return KSFT_SKIP when all VM
 tests are skipped
Message-Id: <179722143591.970686.6686248131890866498.b4-ty@b4>
Date: Sun, 13 Dec 2026 23:10:35 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=421; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=p5kXB4Rh8QSbxJ/+6oyU5FTCwZCdLYTABeIFAzJ0T2w=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2zL1LMlLvj2Zdu363/l647sTXFfMKXQcToJP
 obEy7bMBlSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9sywAKCRC7dyhM23N6
 3uiPEADBzqr7nbUB3p2tb+umu3z0yjFejZN9myX2ZHtvyFZtYpOBSXJ41ccT+oPmLwaOgjUvVO4
 u4Qcfozohfoj8OPZF6JoG/HP8hzKb5VJiA3DlO/3S0AMa0xlvb4b+MfH7xFx4PRugiOx5vx8ieS
 FlmqJ8FmUmFK+2ms3P9eOCX9gh0bf5Z19X0fw6Jju8DH+ldr9yoBmG/SitgWZeQUsQwItY0VY9f
 pIifRRosGuNWqGcFP+qRWlngZWqu8kQBnIh7Csr8gECVadkdt3lRRZ9pS6FRPA1zisTrI4YuwQg
 UONGXerEvsd3IRy+dGEVM9tSKaBhp9UErS2758s6+5dhSBLU9x/ZsGtxkRwVL0lbMW0mgqFigW7
 jarIFBFqbxlbwxJ/oZ5YHcaP5ojefa9l5o8d6ptYznDk3DTE8/9vkbTjsJT6GGYzAFp8LVSUjCq
 YKKblwJ5vCsFNEpAjtTopukvs4pH8ahVAWA/03eWc61tW5Dnbv51Fww95QCxoe7h+m7c0391a8d
 8rjlHRji8pKFN1ot4hOqUE58WWxxSQ4NeJ0Lst+DCoSxrbXNr+V+aHEMaxTBTSykW1+/IM7U4HA
 mRL+1jgmb7arvccKuelm0ICBUtb+EKkjvzbg03Hw3dPumavACMYFseEoz5sv9O6MjiRMleleD6x
 rZzepETmDma7TEg==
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 01:01:30 +0300, Nevzat Kutay Aydoğdu wrote:
> selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped

Applied, thanks!

https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git/log/?h=liveupdate-7.5

[1/1] selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped
      https://git.kernel.org/liveupdate/linux/c/d6fe0b866e87

Best regards,
-- 
Pasha



